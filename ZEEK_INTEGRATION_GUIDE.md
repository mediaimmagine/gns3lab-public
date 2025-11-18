# 🔍 Zeek Network Security Monitor - Integration Guide

**Version:** 1.0  
**Last Updated:** Current Date  
**Purpose:** Integrate Zeek (formerly Bro) into GNS3 Security Lab for network traffic analysis and attack log examination

---

## 📋 Table of Contents

1. [Overview](#overview)
2. [Zeek Architecture in GNS3 Lab](#zeek-architecture-in-gns3-lab)
3. [Prerequisites](#prerequisites)
4. [Topology Design](#topology-design)
5. [Create Zeek Monitoring VM](#create-zeek-monitoring-vm)
6. [Install Zeek on Ubuntu](#install-zeek-on-ubuntu)
7. [Configure Zeek for Network Monitoring](#configure-zeek-for-network-monitoring)
8. [Configure Network Tap/SPAN](#configure-network-tapspan)
9. [Start Zeek and Verify Logs](#start-zeek-and-verify-logs)
10. [Analyze Attack Logs](#analyze-attack-logs)
11. [Student Exercises](#student-exercises)
12. [Troubleshooting](#troubleshooting)

---

## 1. Overview

### What is Zeek?

**Zeek** (formerly Bro) is a powerful network analysis framework that:
- Monitors network traffic passively
- Generates detailed logs of network activity
- Detects anomalies and security events
- Provides protocol analysis
- Creates structured logs for analysis

### Why Zeek in the Security Lab?

- **Attack Analysis:** Students can examine logs from attacks on Metasploitable
- **Traffic Visibility:** See all network communications between Kali and Metasploitable
- **Protocol Understanding:** Learn how protocols work at the network level
- **Security Monitoring:** Understand how IDS/IPS systems detect attacks
- **Forensics:** Practice network forensics and incident response

### Zeek Logs Generated

Zeek creates several log files:
- **conn.log** - Connection logs (TCP/UDP/ICMP)
- **http.log** - HTTP requests and responses
- **dns.log** - DNS queries and responses
- **ssl.log** - SSL/TLS connections
- **files.log** - File transfers
- **notice.log** - Security notices and alerts
- **weird.log** - Unusual network behavior

---

## 2. Zeek Architecture in GNS3 Lab

### Current Lab Topology

```
Internet (192.168.122.0/24)
    │
    │
┌───▼──────────────────────────────────────┐
│         IOSv Router                       │
│  Gi0/2: 192.168.122.2 (Internet)         │
│  Gi0/0: 10.0.20.1 (Kali LAN)             │
│  Gi0/1: 10.0.10.1 (Metasploitable LAN)   │
└───┬──────────────┬───────────────────────┘
    │              │
    │              │
┌───▼────┐    ┌───▼──────────────┐
│  Kali  │    │  Metasploitable  │
│10.0.20.10   │   10.0.10.10     │
└────────┘    └──────────────────┘
```

### Enhanced Topology with Zeek

```
Internet (192.168.122.0/24)
    │
    │
┌───▼──────────────────────────────────────┐
│         IOSv Router                       │
│  Gi0/2: 192.168.122.2 (Internet)         │
│  Gi0/0: 10.0.20.1 (Kali LAN)             │
│  Gi0/1: 10.0.10.1 (Metasploitable LAN)   │
│  Gi0/3: 10.0.30.1 (Monitoring LAN)       │
└───┬──────────────┬──────────────┬────────┘
    │              │              │
    │              │              │
┌───▼────┐    ┌───▼──────────┐ ┌─▼──────────────┐
│  Kali  │    │ Metasploitable│ │  Zeek Monitor  │
│10.0.20.10   │  10.0.10.10   │ │  10.0.30.10    │
└────────┘    └───────────────┘ └────────────────┘
                                              │
                                              │ (SPAN/TAP)
                                              │
                                    Monitors traffic between
                                    Kali ↔ Metasploitable
```

### Monitoring Strategy

**Option 1: Network Tap (Recommended for GNS3)**
- Connect Zeek VM to a switch in promiscuous mode
- Monitor all traffic passing through the switch
- No router configuration needed

**Option 2: SPAN Port (If router supports it)**
- Configure SPAN on IOSv to mirror traffic to Zeek
- More complex but provides router-level visibility

**Option 3: Passive Tap**
- Use a hub (if available) or configure switch port mirroring
- Zeek captures all traffic passively

---

## 3. Prerequisites

### Required Components

- ✅ Existing GNS3 lab with IOSv, Kali, Metasploitable
- ✅ Ubuntu Server 20.04 or 22.04 ISO (for Zeek VM)
- ✅ GNS3 VM with sufficient RAM (add 2 GB for Zeek VM)
- ✅ Network connectivity between all VMs

### System Requirements

| Component | Minimum | Recommended |
|-----------|---------|-------------|
| **Zeek VM RAM** | 2 GB | 4 GB |
| **Zeek VM CPU** | 2 cores | 4 cores |
| **Disk Space** | 20 GB | 50 GB (for logs) |
| **GNS3 VM RAM** | 6 GB total | 8 GB total |

### Network Requirements

- **New Subnet:** `10.0.30.0/24` (Monitoring LAN)
- **Zeek VM IP:** `10.0.30.10/24`
- **Router Interface:** `10.0.30.1/24` (Gi0/3 on IOSv)

---

## 4. Topology Design

### Updated Network Plan

| Network | Subnet | Purpose | Devices |
|---------|--------|---------|---------|
| **Kali LAN** | 10.0.20.0/24 | Attacker network | Kali (10.0.20.10) |
| **Metasploitable LAN** | 10.0.10.0/24 | Victim network | Metasploitable (10.0.10.10) |
| **Monitoring LAN** | 10.0.30.0/24 | Monitoring network | Zeek VM (10.0.30.10) |
| **Internet** | 192.168.122.0/24 | Internet access | NAT-INTERNET |

### Physical Connections

```
1. Add new interface to IOSv: GigabitEthernet0/3
2. Connect IOSv Gi0/3 to Switch4 (new switch)
3. Connect Zeek VM to Switch4
4. Connect Switch4 to Switch2 (Metasploitable switch) for traffic mirroring
   OR
   Configure SPAN on IOSv to mirror Gi0/0 and Gi0/1 to Gi0/3
```

### Recommended Setup: Network Tap Method

**Simplest approach for GNS3:**
1. Create a monitoring switch (Switch4)
2. Connect both Kali and Metasploitable switches to Switch4
3. Connect Zeek VM to Switch4
4. Configure Zeek interface in promiscuous mode
5. Zeek captures all traffic passing through Switch4

---

## 5. Create Zeek Monitoring VM

### 5.1 Download Ubuntu Server ISO

**Ubuntu Server 22.04 LTS:**
- **URL:** `https://ubuntu.com/download/server`
- **File:** `ubuntu-22.04.5-live-server-amd64.iso`
- **Size:** ~1.5 GB

### 5.2 Create Ubuntu VM Template in GNS3

1. **`Edit → Preferences → QEMU → QEMU VMs → New`**
2. **Name:** `Ubuntu Zeek Monitor`
3. **Server/Compute:** Select **`GNS3 VM (GNS3 GENERICA)`** ⚠️ **IMPORTANT**
4. **Type:** QEMU VM
5. **RAM:** `4096 MB` (2 GB minimum, 4 GB recommended)
6. **CPUs:** `2` (4 recommended)
7. **Console type:** `VNC` (for installation) or `telnet` (after setup)
8. **Hard disks:**
   - **Disk image (hda):** Create new disk (20-50 GB)
   - **Disk interface:** `virtio` or `ide`
9. **CD/DVD image:** Browse to `ubuntu-22.04.5-live-server-amd64.iso`
10. **Network:**
    - **Adapters:** `2` (one for management, one for monitoring)
    - **Type:** `virtio-net` or `e1000`
11. Click **Finish**

### 5.3 Install Ubuntu Server

1. Start the VM and open console
2. Follow Ubuntu Server installation wizard:
   - **Language:** English
   - **Keyboard:** Your layout
   - **Network:** Configure during installation (or after)
   - **Storage:** Use entire disk
   - **Profile:**
     - **Name:** `zeek`
     - **Username:** `zeek`
     - **Password:** `zeek123` (or your choice)
   - **SSH:** ✅ Install OpenSSH server
   - **Snaps:** Skip or install as needed
3. Complete installation and reboot

### 5.4 Initial Ubuntu Configuration

**Login and update system:**

```bash
# Login as zeek user
sudo apt update && sudo apt upgrade -y

# Install essential tools
sudo apt install -y curl wget vim net-tools tcpdump wireshark-common

# Install build tools (needed for Zeek)
sudo apt install -y cmake make gcc g++ flex bison libpcap-dev libssl-dev python3 python3-dev swig zlib1g-dev
```

---

## 6. Install Zeek on Ubuntu

### 6.1 Install Zeek from Official Repository (Recommended)

**This is the easiest method:**

```bash
# Add Zeek repository
echo 'deb http://download.opensuse.org/repositories/security:/zeek/xUbuntu_22.04/ /' | sudo tee /etc/apt/sources.list.d/security:zeek.list

# Import repository key
curl -fsSL https://download.opensuse.org/repositories/security:zeek/xUbuntu_22.04/Release.key | gpg --dearmor | sudo tee /etc/apt/trusted.gpg.d/security_zeek.gpg > /dev/null

# Update package list
sudo apt update

# Install Zeek
sudo apt install -y zeek

# Verify installation
zeek --version
```

### 6.2 Alternative: Install from Source (Advanced)

**If repository method doesn't work:**

```bash
# Install dependencies
sudo apt install -y cmake make gcc g++ flex bison libpcap-dev libssl-dev python3 python3-dev swig zlib1g-dev libmaxminddb-dev libcurl4-openssl-dev

# Download Zeek source
cd /tmp
wget https://download.zeek.org/zeek-6.0.0.tar.gz
tar -xzf zeek-6.0.0.tar.gz
cd zeek-6.0.0

# Configure and build
./configure --prefix=/opt/zeek
make -j$(nproc)
sudo make install

# Add to PATH
echo 'export PATH=/opt/zeek/bin:$PATH' | sudo tee -a /etc/profile
source /etc/profile
```

### 6.3 Verify Zeek Installation

```bash
# Check Zeek version
zeek --version

# Check Zeek installation path
which zeek

# List Zeek scripts
zeek --help
```

**Expected output:**
```
zeek version 6.0.0
```

---

## 7. Configure Zeek for Network Monitoring

### 7.1 Configure Network Interfaces

**Identify monitoring interface:**

```bash
# List network interfaces
ip addr show

# Identify which interface will monitor traffic
# Typically: eth1 for monitoring, eth0 for management
```

**Configure management interface (eth0):**

```bash
# Edit network configuration
sudo nano /etc/netplan/00-installer-config.yaml
```

**Add configuration:**

```yaml
network:
  version: 2
  ethernets:
    eth0:
      addresses:
        - 10.0.30.10/24
      gateway4: 10.0.30.1
      nameservers:
        addresses:
          - 8.8.8.8
    eth1:
      # Leave unconfigured for promiscuous mode monitoring
```

**Apply configuration:**

```bash
sudo netplan apply
```

### 7.2 Configure Zeek

**Create Zeek configuration directory:**

```bash
# Create site-specific configuration
sudo mkdir -p /opt/zeek/share/zeek/site
sudo mkdir -p /opt/zeek/logs
sudo mkdir -p /opt/zeek/spool
```

**Create local.zeek configuration:**

```bash
sudo nano /opt/zeek/share/zeek/site/local.zeek
```

**Add configuration:**

```zeek
# Zeek local configuration for GNS3 Security Lab

# Network interfaces to monitor
# Replace eth1 with your monitoring interface name
redef interfaces += "eth1";

# Log directory
redef Log::default_logdir = "/opt/zeek/logs";

# Enable all log types
@load base/protocols/conn
@load base/protocols/dhcp
@load base/protocols/dns
@load base/protocols/ftp
@load base/protocols/http
@load base/protocols/irc
@load base/protocols/kerberos
@load base/protocols/modbus
@load base/protocols/mysql
@load base/protocols/ntlm
@load base/protocols/pop3
@load base/protocols/radius
@load base/protocols/rdp
@load base/protocols/rfb
@load base/protocols/sip
@load base/protocols/smb
@load base/protocols/smtp
@load base/protocols/snmp
@load base/protocols/socks
@load base/protocols/ssh
@load base/protocols/ssl
@load base/files/extract
@load base/files/hash
@load base/files/pe
@load base/frameworks/notice
@load base/frameworks/signatures
@load base/frameworks/software
@load base/frameworks/sumstats
@load base/frameworks/tunnels
@load base/policy/frameworks/dpd
@load base/policy/frameworks/intel
@load base/policy/frameworks/notice
@load base/policy/frameworks/software
@load base/policy/frameworks/telemetry
@load base/policy/protocols/conn/known-hosts
@load base/policy/protocols/conn/known-services
@load base/policy/protocols/dhcp/software
@load base/policy/protocols/dhcp/known-devices-and-hostnames
@load base/policy/protocols/dns/auth-addl
@load base/policy/protocols/dns/detect-external-names
@load base/policy/protocols/ftp/detect
@load base/policy/protocols/ftp/detect-bruteforcing
@load base/policy/protocols/ftp/software
@load base/policy/protocols/http/detect-sqli
@load base/policy/protocols/http/detect-webapps
@load base/policy/protocols/http/header-names
@load base/policy/protocols/http/software
@load base/policy/protocols/http/software-browser-plugins
@load base/policy/protocols/http/var-extraction/cookies
@load base/policy/protocols/http/var-extraction/uris
@load base/policy/protocols/irc/dcc-send
@load base/policy/protocols/irc/software
@load base/policy/protocols/modbus/known-masters-slaves
@load base/policy/protocols/modbus/track-memmap
@load base/policy/protocols/mysql/software
@load base/policy/protocols/ntlm/audit
@load base/policy/protocols/pop3/software
@load base/policy/protocols/rdp/indicate_ssl
@load base/policy/protocols/sip/events
@load base/policy/protocols/smb/log-cmds
@load base/policy/protocols/smtp/entities
@load base/policy/protocols/smtp/software
@load base/policy/protocols/snmp/software
@load base/policy/protocols/ssh/detect-bruteforcing
@load base/policy/protocols/ssh/geo-data
@load base/policy/protocols/ssh/interesting-hostnames
@load base/policy/protocols/ssh/software
@load base/policy/protocols/ssl/expiring-certs
@load base/policy/protocols/ssl/extract-certs-pem
@load base/policy/protocols/ssl/known-certs
@load base/policy/protocols/ssl/log-hostcerts-only
@load base/policy/protocols/ssl/validate-certs
@load base/policy/protocols/starttls/disable-smtp-analyzers-for-tls
@load base/policy/tuning/json-logs
@load base/policy/tuning/logs-to-elasticsearch/main
@load base/policy/tuning/track-all-assets
@load base/policy/tuning/defaults

# Local network configuration
# Define your local networks
redef Site::local_nets = {
    10.0.0.0/8,
    192.168.0.0/16
};

# Log rotation
redef Log::default_rotation_interval = 1 day;
redef Log::default_mgmt_log_rotation_interval = 1 day;

# Enable file extraction (optional, for malware analysis)
# redef FileExtract::prefix = "/opt/zeek/extract/";
```

**Save and exit:** `Ctrl+X`, `Y`, `Enter`

### 7.3 Set Monitoring Interface to Promiscuous Mode

**Create startup script:**

```bash
sudo nano /usr/local/bin/zeek-start.sh
```

**Add content:**

```bash
#!/bin/bash
# Zeek startup script for GNS3 Security Lab

# Set monitoring interface to promiscuous mode
# Replace eth1 with your monitoring interface
sudo ip link set eth1 promisc on

# Start Zeek
sudo /opt/zeek/bin/zeekctl deploy
```

**Make executable:**

```bash
sudo chmod +x /usr/local/bin/zeek-start.sh
```

---

## 8. Configure Network Tap/SPAN

### Option 1: Network Tap (Recommended for GNS3)

**This is the simplest method - no router configuration needed:**

1. **In GNS3 topology:**
   - Add a new **Ethernet Switch** (Switch4 - Monitoring Switch)
   - Connect **Switch2** (Metasploitable switch) to **Switch4**
   - Connect **Switch3** (Kali switch) to **Switch4**
   - Connect **Zeek VM eth1** to **Switch4**

2. **Configure Zeek interface:**
   ```bash
   # Set interface to promiscuous mode
   sudo ip link set eth1 promisc on
   
   # Verify
   ip link show eth1
   # Should show: PROMISC
   ```

### Option 2: SPAN Port on IOSv Router

**If your IOSv supports SPAN (not all versions do):**

**On IOSv console:**

```cisco
conf t
!
! Configure SPAN to mirror traffic from Gi0/0 and Gi0/1 to Gi0/3
monitor session 1 source interface GigabitEthernet0/0 both
monitor session 1 source interface GigabitEthernet0/1 both
monitor session 1 destination interface GigabitEthernet0/3
!
end
write memory
```

**Note:** Not all IOSv images support SPAN. If this doesn't work, use Option 1.

### Option 3: Hub (If Available)

**If GNS3 has a hub device:**
- Connect Kali, Metasploitable, and Zeek to the same hub
- Hub broadcasts all traffic to all ports
- Zeek captures everything in promiscuous mode

---

## 9. Start Zeek and Verify Logs

### 9.1 Initialize Zeek

**First-time setup:**

```bash
# Navigate to Zeek directory
cd /opt/zeek

# Initialize Zeek (if not already done)
sudo /opt/zeek/bin/zeekctl install

# Check status
sudo /opt/zeek/bin/zeekctl status
```

### 9.2 Start Zeek

```bash
# Start Zeek
sudo /opt/zeek/bin/zeekctl start

# Check status
sudo /opt/zeek/bin/zeekctl status

# View logs
sudo /opt/zeek/bin/zeekctl logs
```

**Expected output:**
```
Name         Type       Host          Status    Pid    Started
zeek         standalone localhost     running   12345  01 Jan 00:00:00
```

### 9.3 Verify Log Generation

**Check log directory:**

```bash
# List log files
ls -lh /opt/zeek/logs/current/

# View connection log (real-time)
sudo tail -f /opt/zeek/logs/current/conn.log

# View HTTP log
sudo tail -f /opt/zeek/logs/current/http.log
```

**Generate test traffic:**

```bash
# From Kali, ping Metasploitable
ping -c 5 10.0.10.10

# From Kali, make HTTP request to Metasploitable
curl http://10.0.10.10
```

**Check Zeek logs:**

```bash
# View recent connections
sudo tail -20 /opt/zeek/logs/current/conn.log

# You should see entries for the ping and HTTP requests
```

### 9.4 Create Log Viewing Script

**Create convenient log viewer:**

```bash
sudo nano /usr/local/bin/zeek-logs.sh
```

**Add content:**

```bash
#!/bin/bash
# Zeek log viewer for GNS3 Security Lab

LOG_DIR="/opt/zeek/logs/current"

echo "=== Zeek Logs - GNS3 Security Lab ==="
echo ""
echo "Available logs:"
ls -lh $LOG_DIR/*.log
echo ""
echo "Select log to view:"
echo "1) conn.log - Connections"
echo "2) http.log - HTTP traffic"
echo "3) dns.log - DNS queries"
echo "4) ssl.log - SSL/TLS"
echo "5) notice.log - Security notices"
echo "6) files.log - File transfers"
echo "7) All logs (tail -f)"
echo ""
read -p "Choice [1-7]: " choice

case $choice in
    1) sudo tail -f $LOG_DIR/conn.log ;;
    2) sudo tail -f $LOG_DIR/http.log ;;
    3) sudo tail -f $LOG_DIR/dns.log ;;
    4) sudo tail -f $LOG_DIR/ssl.log ;;
    5) sudo tail -f $LOG_DIR/notice.log ;;
    6) sudo tail -f $LOG_DIR/files.log ;;
    7) sudo tail -f $LOG_DIR/*.log ;;
    *) echo "Invalid choice" ;;
esac
```

**Make executable:**

```bash
sudo chmod +x /usr/local/bin/zeek-logs.sh
```

---

## 10. Analyze Attack Logs

### 10.1 Basic Log Analysis

**View connection log:**

```bash
# View all connections
sudo cat /opt/zeek/logs/current/conn.log | zeek-cut ts id.orig_h id.orig_p id.resp_h id.resp_p proto service duration

# View connections to Metasploitable
sudo cat /opt/zeek/logs/current/conn.log | zeek-cut ts id.orig_h id.resp_h id.resp_p service | grep 10.0.10.10

# View HTTP requests
sudo cat /opt/zeek/logs/current/http.log | zeek-cut ts id.orig_h id.resp_h method uri status_code
```

### 10.2 Analyze Attack Traffic

**Example: Nmap scan from Kali to Metasploitable**

**From Kali:**
```bash
nmap -sS -p 1-1000 10.0.10.10
```

**On Zeek VM, analyze logs:**

```bash
# View all connections during scan
sudo cat /opt/zeek/logs/current/conn.log | zeek-cut ts id.orig_h id.resp_h id.resp_p proto state | grep 10.0.10.10

# Count connection attempts
sudo cat /opt/zeek/logs/current/conn.log | grep 10.0.10.10 | wc -l

# View connection states (SYN, ESTABLISHED, etc.)
sudo cat /opt/zeek/logs/current/conn.log | zeek-cut ts id.orig_h id.resp_h id.resp_p state | grep 10.0.10.10
```

### 10.3 View Security Notices

**Zeek generates security notices for suspicious activity:**

```bash
# View all security notices
sudo cat /opt/zeek/logs/current/notice.log | zeek-cut ts note msg src dst

# View notices related to Metasploitable
sudo cat /opt/zeek/logs/current/notice.log | grep 10.0.10.10
```

### 10.4 Export Logs for Analysis

**Convert logs to readable format:**

```bash
# Install zeek-cut if not available
sudo apt install -y zeek

# Export connections to CSV
sudo cat /opt/zeek/logs/current/conn.log | zeek-cut -d ts id.orig_h id.orig_p id.resp_h id.resp_p proto service duration > /tmp/connections.csv

# View CSV
cat /tmp/connections.csv
```

---

## 11. Student Exercises

### Exercise 1: Basic Traffic Monitoring

**Objective:** Understand basic Zeek log structure

**Steps:**
1. Start Zeek monitoring
2. Generate normal traffic (ping, HTTP requests)
3. Examine `conn.log` and `http.log`
4. Identify source IPs, destination IPs, protocols, ports

**Questions:**
- What protocols are being used?
- What ports are being accessed?
- What is the duration of connections?

### Exercise 2: Port Scan Detection

**Objective:** Detect and analyze port scans

**Steps:**
1. From Kali, run: `nmap -sS 10.0.10.10`
2. Examine Zeek `conn.log`
3. Count connection attempts
4. Identify scan patterns

**Questions:**
- How many connection attempts were made?
- What ports were scanned?
- How can you identify this as a scan vs normal traffic?

### Exercise 3: HTTP Attack Analysis

**Objective:** Analyze HTTP-based attacks

**Steps:**
1. From Kali, run: `nikto -h http://10.0.10.10`
2. Examine Zeek `http.log`
3. Identify attack patterns
4. Review `notice.log` for security alerts

**Questions:**
- What HTTP methods were used?
- What URIs were accessed?
- What status codes were returned?
- Did Zeek generate any security notices?

### Exercise 4: Metasploit Attack Logging

**Objective:** Log and analyze Metasploit exploits

**Steps:**
1. From Kali, launch Metasploit
2. Exploit a vulnerability on Metasploitable
3. Examine Zeek logs during and after exploit
4. Identify the attack sequence

**Questions:**
- What connections were established?
- What protocols were used?
- Can you identify the exploit payload?
- What happened after successful exploitation?

### Exercise 5: Log Correlation

**Objective:** Correlate multiple log sources

**Steps:**
1. Perform a multi-stage attack
2. Examine multiple Zeek logs simultaneously
3. Correlate events across logs
4. Create a timeline of the attack

**Questions:**
- How do different logs relate to each other?
- Can you reconstruct the attack timeline?
- What indicators of compromise (IOCs) can you identify?

---

## 12. Troubleshooting

### Problem: Zeek not capturing traffic

**Solution:**
1. Verify interface is in promiscuous mode:
   ```bash
   ip link show eth1
   # Should show: PROMISC
   ```
2. Check interface is up:
   ```bash
   sudo ip link set eth1 up
   ```
3. Verify network tap/SPAN is configured correctly
4. Test with tcpdump:
   ```bash
   sudo tcpdump -i eth1 -n
   # Should show traffic
   ```

### Problem: No logs being generated

**Solution:**
1. Check Zeek status:
   ```bash
   sudo /opt/zeek/bin/zeekctl status
   ```
2. Check Zeek logs for errors:
   ```bash
   sudo /opt/zeek/bin/zeekctl logs
   ```
3. Verify configuration:
   ```bash
   sudo /opt/zeek/bin/zeekctl check
   ```
4. Restart Zeek:
   ```bash
   sudo /opt/zeek/bin/zeekctl restart
   ```

### Problem: Interface not found

**Solution:**
1. List all interfaces:
   ```bash
   ip addr show
   ```
2. Update `local.zeek` with correct interface name
3. Restart Zeek:
   ```bash
   sudo /opt/zeek/bin/zeekctl restart
   ```

### Problem: Permission denied accessing logs

**Solution:**
```bash
# Change log directory permissions
sudo chmod -R 755 /opt/zeek/logs

# Or add user to zeek group (if exists)
sudo usermod -aG zeek $USER
```

### Problem: High CPU usage

**Solution:**
1. Reduce log verbosity in `local.zeek`
2. Filter unnecessary protocols
3. Increase VM CPU cores
4. Use log rotation more aggressively

---

## 📚 Quick Reference

### Zeek Commands

```bash
# Start Zeek
sudo /opt/zeek/bin/zeekctl start

# Stop Zeek
sudo /opt/zeek/bin/zeekctl stop

# Restart Zeek
sudo /opt/zeek/bin/zeekctl restart

# Check status
sudo /opt/zeek/bin/zeekctl status

# View logs
sudo /opt/zeek/bin/zeekctl logs

# Deploy configuration
sudo /opt/zeek/bin/zeekctl deploy
```

### Log Locations

- **Current logs:** `/opt/zeek/logs/current/`
- **Archived logs:** `/opt/zeek/logs/`
- **Configuration:** `/opt/zeek/share/zeek/site/local.zeek`

### Useful Log Analysis Commands

```bash
# View connections
sudo cat /opt/zeek/logs/current/conn.log | zeek-cut ts id.orig_h id.resp_h service

# View HTTP requests
sudo cat /opt/zeek/logs/current/http.log | zeek-cut ts method uri status_code

# View security notices
sudo cat /opt/zeek/logs/current/notice.log | zeek-cut ts note msg

# Count connections
sudo cat /opt/zeek/logs/current/conn.log | wc -l
```

---

## ✅ Integration Checklist

- [ ] Ubuntu Server VM created and installed
- [ ] Zeek installed and verified
- [ ] Network topology updated with monitoring LAN
- [ ] IOSv router configured with new interface (Gi0/3)
- [ ] Network tap/SPAN configured
- [ ] Zeek configuration created (`local.zeek`)
- [ ] Monitoring interface set to promiscuous mode
- [ ] Zeek started and running
- [ ] Test traffic generated and logged
- [ ] Logs verified and accessible
- [ ] Student exercises prepared

---

**Congratulations!** 🎉 Zeek is now integrated into your GNS3 Security Lab!

**Next Steps:**
- Test with various attack scenarios
- Create custom Zeek scripts for specific detections
- Set up log aggregation and visualization (optional)
- Prepare student lab exercises

---

**Document Version:** 1.0  
**Last Updated:** Current Date  
**Maintained by:** GNS3 Security Lab Team


