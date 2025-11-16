# GNS3 Security Lab - Attack Detection & Monitoring System

> **Complete lab environment for cybersecurity education with real-time attack monitoring and visual log analysis**

[![Lab Type](https://img.shields.io/badge/Lab-Security%20Testing-red)](https://github.com)
[![Platform](https://img.shields.io/badge/Platform-GNS3-blue)](https://gns3.com)
[![License](https://img.shields.io/badge/License-MIT-green)](LICENSE)

---

## 📋 Table of Contents

- [Overview](#overview)
- [Quick Start](#quick-start)
- [Lab Topology](#lab-topology)
- [Prerequisites](#prerequisites)
- [Installation Guide](#installation-guide)
- [Project Structure](#project-structure)
- [Usage](#usage)
- [Attack Scenarios](#attack-scenarios)
- [Troubleshooting](#troubleshooting)
- [Contributing](#contributing)

---

## ⚠️ **CRITICAL WARNINGS**

### **1. Path Conventions**

This documentation uses **generic path placeholders** for portability across different users and systems.

**When you see:** `C:\Users\<YourUsername>\`  
**Replace with:** Your actual Windows username (e.g., `C:\Users\student01\`)

**📖 Read the complete guide:** [`PATH_CONVENTIONS.md`](PATH_CONVENTIONS.md)

**Quick check - Find your username:**
```powershell
echo %USERNAME%
# Or in PowerShell:
$env:USERNAME
```

### **2. VM Location Requirement** 🔥 **CRITICAL!**

**⚠️ VMs MUST be placed in the standard Virtual Machines directory!**

**Required location:**
```
C:\Users\<YourUsername>\Documents\Virtual Machines\
```

**Common mistake that breaks everything:**
- ❌ Downloading VMs to `Downloads\` folder
- ❌ Extracting to Desktop or other locations
- ❌ Leaving VMs in temporary folders

**Result:** VMware will work, BUT **GNS3 won't see the VMs!**

**Solution:** ALWAYS download/move VMs to:
```
C:\Users\<YourUsername>\Documents\Virtual Machines\[VM_Name]\
```

**📖 See troubleshooting:** [`COMMON_ISSUES_AND_SOLUTIONS.md`](COMMON_ISSUES_AND_SOLUTIONS.md)

### **3. GNS3 Version Matching** 🔥 **CRITICAL!**

**⚠️ GNS3 application and GNS3 VM MUST be the same version!**

**Version mismatch errors:**
```
Error: GNS3 version 2.2.54 is not the same as GNS3 VM version 2.2.49
Cannot create nodes
Cannot add devices to topology
```

**Solutions:**
- **Option 1 (Recommended):** Use local server (no VM needed for this lab)
- **Option 2:** Downgrade GNS3 app to match VM version
- **Option 3:** Download matching GNS3 VM version

**When downloading:**
- ✅ **Check versions match** before installation
- ✅ GNS3 app from: https://gns3.com/software/download
- ✅ GNS3 VM from: https://gns3.com/software/download-vm
- ✅ Both must be **same version number** (e.g., both 2.2.49)

**📖 See troubleshooting:** [`COMMON_ISSUES_AND_SOLUTIONS.md`](COMMON_ISSUES_AND_SOLUTIONS.md) Issue #9

### **4. VMware/GNS3 Conflict** ⚠️ **IMPORTANT!**

**⚠️ When using GNS3 VM: VMware and GNS3 cannot both be open!**

**Error you'll see:**
```
"The VM appears in use"
"GNS3 VM is already being used"
```

**The Golden Rule:**
- ❌ Don't open VMware while GNS3 is running
- ❌ Don't open GNS3 while VMware is open
- ✅ Close one before opening the other

**Or:** Use local server (no VM needed) - avoids this problem entirely!

**📖 See troubleshooting:** [`COMMON_ISSUES_AND_SOLUTIONS.md`](COMMON_ISSUES_AND_SOLUTIONS.md) Issue #10

---

## 🎯 Overview

This GNS3 security lab provides a complete environment for learning and demonstrating:

- 🔥 **Firewall Configuration** - OPNsense with custom rules
- 🎯 **Attack Simulation** - Multiple penetration testing scenarios
- 📊 **Real-Time Monitoring** - Beautiful web-based dashboard
- 📈 **Log Analysis** - Automated attack detection
- 🛡️ **Defense Strategies** - IDS/IPS integration

### What You'll Get

```
[Kali Linux] ──attacks──> [OPNsense Firewall] ──protects──> [Metasploitable]
   Attacker                        ↓                              Victim
                            logs everything
                                   ↓
                    [Log Server + Web Dashboard]
                     Real-time visualization
```

### Key Features

✅ **One-Command Setup** - Automated installation scripts  
✅ **Real-Time Dashboard** - See attacks as they happen  
✅ **Attack Detection** - Automatic identification of port scans, brute force, etc.  
✅ **Complete Documentation** - Step-by-step guides included  
✅ **3-Hour Setup** - From zero to working demo  
✅ **Professional Quality** - Production-ready monitoring system  

---

## 🚀 Quick Start

### For Your New PC with VMware/KVM Enabled

1. **Clone this repository**
```bash
git clone https://github.com/YOUR_USERNAME/GNS3-Security-Lab.git
cd GNS3-Security-Lab
```

2. **Read the setup guide**
```bash
# Start with this comprehensive guide
cat docs/QUICKSTART_ATTACK_LAB.md

# Or use the checklist to track progress
cat docs/GNS3_LAB_SETUP_CHECKLIST.md
```

3. **Download required VMs** (see [Prerequisites](#prerequisites))

4. **Build the lab** (3-4 hours)
   - Import VMs to GNS3
   - Build topology
   - Configure networks
   - Deploy dashboard

5. **Start attacking!** 🎯

---

## 🏗️ Lab Topology

```
                    ┌──────────────────────┐
                    │   Web Dashboard      │
                    │   192.168.50.10      │
                    │   Port: 5000         │
                    │   ┌──────────────┐   │
                    │   │ Real-time    │   │
                    │   │ Log Stream   │   │
                    │   │ Attack Stats │   │
                    │   │ Alerts       │   │
                    │   └──────────────┘   │
                    └──────────▲───────────┘
                               │
                         syslog UDP:514
                               │
    ┌──────────────────────────┴────────────────────────┐
    │                                                    │
┌───┴────┐              ┌─────────────┐         ┌──────┴───────┐
│  Kali  │─────────────►│  OPNsense   │────────►│Metasploitable│
│ Linux  │   Attack     │  Firewall   │ Protect │      2       │
└────────┘   Network    └─────────────┘ Network └──────────────┘
192.168.1.10         .1.1 ←→ .2.1           192.168.2.100
                     .50.20 (Management)

  Attacker              Logs & Filters           Victim
```

### Network Configuration

| Segment | Network | Purpose | Devices |
|---------|---------|---------|---------|
| **Attack Network** | 192.168.1.0/24 | Attacker zone | Kali, OPNsense WAN |
| **Protected Network** | 192.168.2.0/24 | Victim zone | Metasploitable, OPNsense LAN |
| **Management Network** | 192.168.50.0/24 | Monitoring | Log Server, OPNsense OPT1 |

---

## 📦 Prerequisites

### Host System Requirements

| Component | Minimum | Recommended |
|-----------|---------|-------------|
| **RAM** | 16 GB | 24 GB |
| **CPU** | 4 cores | 8 cores |
| **Storage** | 100 GB free | 200 GB free |
| **Virtualization** | VT-x/AMD-V enabled | ✅ Already enabled on new PC! |
| **OS** | Windows 10/11 or Linux | Windows 11 |

### Software Requirements

1. **GNS3** (latest version)
   - Download: https://gns3.com/software/download

2. **VMware Workstation** ✅ Already installed on new PC!
   - Version: Latest

### VM Images to Download

| VM | Size | Purpose | Download Link |
|----|------|---------|---------------|
| **Kali Linux** | ~3 GB | Attacker | https://www.kali.org/get-kali/ |
| **OPNsense** | ~500 MB | Firewall | https://opnsense.org/download/ |
| **Metasploitable 2** | ~800 MB | Victim | https://sourceforge.net/projects/metasploitable/ |
| **Ubuntu Server 22.04** | ~1.5 GB | Log Server | https://ubuntu.com/download/server |

**Total Download Size**: ~6 GB  
**Total Lab Size**: ~15 GB (with snapshots)

---

## 📚 Installation Guide

### Phase 1: Prepare GNS3 (30 minutes)

1. **Install GNS3** on your new PC
```bash
# Windows: Run installer
# Configure GNS3 VM (VMware)
# Allocate 4GB RAM, 2 CPU cores
```

2. **Import VMs to VMware**
   - Create VMs for each downloaded image
   - Configure network adapters (see docs)

3. **Add VMs to GNS3**
   - Edit → Preferences → VMware VMs → New
   - Import each VM

### Phase 2: Build Topology (30 minutes)

Follow the detailed guide: `docs/QUICKSTART_ATTACK_LAB.md`

**Quick summary:**
1. Create new GNS3 project
2. Add 3x switches
3. Add 4x VMs
4. Connect according to topology
5. Start all VMs

### Phase 3: Configure Network (45 minutes)

**See**: `docs/GNS3_LAB_SETUP_CHECKLIST.md` for step-by-step checklist

**Key configurations:**
- Kali: 192.168.1.10
- OPNsense: 192.168.1.1 / 192.168.2.1 / 192.168.50.20
- Metasploitable: 192.168.2.100
- Ubuntu: 192.168.50.10

### Phase 4: Deploy Dashboard (30 minutes)

On the Ubuntu log server:

```bash
# Copy the setup script
cd /tmp
# (Transfer setup_log_server.sh from this repo)

# Run automated setup
sudo bash setup_log_server.sh

# Wait ~10 minutes for installation
# Access dashboard at: http://192.168.50.10:5000
```

**That's it!** 🎉

---

## 📁 Project Structure

```
GNS3-Security-Lab/
│
├── 📄 README.md                     # This file
├── 📄 LICENSE                       # MIT License
│
├── 📂 docs/                         # Complete documentation
│   ├── GNS3_ATTACK_LAB_README.md    # Comprehensive overview
│   ├── QUICKSTART_ATTACK_LAB.md     # 3-hour quick start guide
│   ├── GNS3_LAB_SETUP_CHECKLIST.md  # Step-by-step checklist
│   └── SIMPLE_ATTACK_LAB_GUIDE.md   # Detailed implementation
│
├── 📂 dashboard/                    # Web-based monitoring dashboard
│   ├── realtime_log_dashboard.py    # Flask backend server
│   └── templates/
│       └── dashboard.html           # Beautiful web interface
│
├── 📂 scripts/                      # Automation & analysis tools
│   ├── Start-GNS3.ps1               # ⭐ Safely start GNS3 (removes locks)
│   ├── Start-GNS3.bat               # Batch wrapper for Start-GNS3.ps1
│   ├── Stop-GNS3.ps1                # ⭐ Safely stop GNS3 (releases locks)
│   ├── Stop-GNS3.bat                # Batch wrapper for Stop-GNS3.ps1
│   ├── setup_log_server.sh          # One-command Ubuntu setup
│   ├── firewall_log_analyzer.py     # CLI log analysis tool
│   └── README_SCRIPTS.md            # Scripts documentation
│
└── 📂 configs/                      # Configuration examples
    └── gns3_lab_configs.txt         # Quick reference configs
```

---

## 🎮 Usage

### Starting the Lab

#### **⭐ Recommended: Use the Automated Scripts**

**Start GNS3 safely:**
```powershell
# Navigate to scripts folder
cd C:\Users\<YourUsername>\Documents\gns3securitylab\scripts

# Run the start script (handles locks, conflicts, etc.)
.\Start-GNS3.ps1
```

**Or simply double-click:** `Start-GNS3.bat` in the `scripts` folder

**Stop GNS3 safely:**
```powershell
# When finished working
.\Stop-GNS3.ps1
```

**Or double-click:** `Stop-GNS3.bat`

**Benefits:**
- ✅ Automatically removes lock files
- ✅ Detects VMware conflicts
- ✅ Cleans up stuck processes
- ✅ Prevents "VM already in use" errors

📖 **See:** [`scripts/README_SCRIPTS.md`](scripts/README_SCRIPTS.md) for detailed documentation

#### **Manual Method (Alternative)**

1. **Open GNS3** on your new PC
2. **Open project**: `Attack_Lab` (or your project name)
3. **Start all devices**: Right-click → Start
4. **Access dashboard**: http://192.168.50.10:5000

### Monitoring Dashboard

The dashboard provides:
- 📊 **Real-time statistics**
  - Total events
  - Blocked/Allowed counts
  - Attack detection
  
- 📋 **Live log stream**
  - Color-coded events
  - Attack type badges
  - Timestamp tracking
  
- 🎯 **Top attackers**
  - Source IP ranking
  - Event counts
  
- 🔌 **Top ports**
  - Targeted services
  - Attack patterns

### Basic Commands

**On Kali (Attacker):**
```bash
# Test connectivity
ping 192.168.2.100

# Port scan
nmap -p 1-1000 192.168.2.100

# Service scan
nmap -sV 192.168.2.100

# Metasploit
msfconsole
```

**On Ubuntu (Log Server):**
```bash
# Monitor logs in terminal
monitor-logs.sh

# View statistics
log-stats.sh

# Check dashboard status
sudo systemctl status firewall-dashboard

# Restart dashboard
sudo systemctl restart firewall-dashboard
```

**On OPNsense (Web GUI):**
```
URL: https://192.168.50.20
User: root
Password: (your password)

Navigate to:
- Firewall → Rules → WAN (manage rules)
- System → Log Files → Firewall (view logs)
- Firewall → Diagnostics → States (live connections)
```

---

## 🎯 Attack Scenarios

### Scenario 1: Port Scan Detection
```bash
# From Kali
nmap -sS -p 1-1000 192.168.2.100
```
**Expected Result**: Hundreds of blocked connection attempts, dashboard detects port scan

### Scenario 2: Service Exploitation
```bash
# From Kali
msfconsole
use exploit/unix/ftp/vsftpd_234_backdoor
set RHOSTS 192.168.2.100
set LHOST 192.168.1.10
exploit
```
**Expected Result**: FTP connections logged, potential backdoor access

### Scenario 3: Brute Force Attack
```bash
# From Kali
hydra -l msfadmin -P /usr/share/wordlists/rockyou.txt ssh://192.168.2.100 -t 4
```
**Expected Result**: Multiple failed SSH attempts, brute force detection

### Scenario 4: Web Vulnerability Scan
```bash
# From Kali
nikto -h http://192.168.2.100
dirb http://192.168.2.100
```
**Expected Result**: Multiple HTTP requests logged, web scanner detected

### Scenario 5: Network Sniffing
```bash
# From Kali
sudo tcpdump -i eth0 -w capture.pcap
# Or use Wireshark
```
**Expected Result**: Passive monitoring, no firewall alerts

---

## 🔧 Troubleshooting

### Dashboard Not Loading?

```bash
# Check if service is running
sudo systemctl status firewall-dashboard

# Check if port is open
sudo netstat -tlnp | grep 5000

# Check firewall
sudo ufw status
sudo ufw allow 5000/tcp

# Restart service
sudo systemctl restart firewall-dashboard

# Check logs
sudo journalctl -u firewall-dashboard -f
```

### No Logs Appearing?

```bash
# Check rsyslog is running
sudo systemctl status rsyslog

# Check if listening on port 514
sudo netstat -ulnp | grep 514

# Send test log
logger -n 192.168.50.10 -P 514 "Test message"

# Check if received
sudo tail -f /var/log/firewall.log | grep "Test message"

# Restart rsyslog
sudo systemctl restart rsyslog
```

### VMs Can't Communicate?

```bash
# Check IP configuration
ip addr show

# Check routing
ip route show

# Check GNS3 connections
# Verify cables are connected in topology

# Test from OPNsense console
# Diagnostics → Ping
```

### OPNsense Not Sending Logs?

1. Check syslog configuration:
   - System → Settings → Logging / Targets
   - Verify server IP: 192.168.50.10
   - Verify port: 514
   - Protocol: UDP

2. Test connectivity:
   - Diagnostics → Ping → 192.168.50.10
   - Should succeed

3. Enable firewall logging:
   - Firewall → Settings → Advanced
   - Check all logging options

### Kali Can't Reach Metasploitable?

```bash
# Check routing on Kali
ip route show
# Should have: default via 192.168.1.1

# Add route manually if missing
sudo ip route add default via 192.168.1.1

# Check OPNsense NAT rules
# Firewall → NAT → Outbound
# Should have automatic NAT

# Test connectivity
ping 192.168.1.1  # OPNsense WAN
ping 192.168.2.100  # Metasploitable
```

---

## 📖 Documentation

### Core Guides

1. **[QUICKSTART_ATTACK_LAB.md](docs/QUICKSTART_ATTACK_LAB.md)**
   - 3-hour quick start guide
   - Step-by-step setup
   - All commands included

2. **[GNS3_LAB_SETUP_CHECKLIST.md](docs/GNS3_LAB_SETUP_CHECKLIST.md)**
   - Complete checklist
   - Track your progress
   - Troubleshooting log

3. **[GNS3_ATTACK_LAB_README.md](docs/GNS3_ATTACK_LAB_README.md)**
   - Comprehensive overview
   - Multiple approaches
   - Enhancement ideas

4. **[SIMPLE_ATTACK_LAB_GUIDE.md](docs/SIMPLE_ATTACK_LAB_GUIDE.md)**
   - Detailed implementation
   - Alternative setups
   - Advanced configurations

### Additional Resources

- **Configuration Reference**: `configs/gns3_lab_configs.txt`
- **Log Analyzer Tool**: `scripts/firewall_log_analyzer.py`
- **Setup Script**: `scripts/setup_log_server.sh`

---

## 🎓 Learning Objectives

Students will learn:

- ✅ Network topology design and implementation
- ✅ Firewall configuration and rule management
- ✅ Attack methodologies (reconnaissance, exploitation, post-exploitation)
- ✅ Log analysis and correlation
- ✅ Real-time security monitoring
- ✅ Attack pattern recognition
- ✅ Security event visualization
- ✅ Incident response procedures

---

## 🛡️ Security & Ethics

⚠️ **IMPORTANT LEGAL NOTICE**

This lab is for **EDUCATIONAL PURPOSES ONLY**. 

- ✅ Use only in isolated lab environment
- ✅ Do NOT attack systems you don't own
- ✅ Keep VMs in isolated network (no internet access)
- ✅ Understand legal implications of security testing
- ❌ Never use these techniques on production systems
- ❌ Never attack systems without explicit permission

**Violating these guidelines may result in legal consequences.**

---

## 📊 Performance & Resources

### Resource Usage (Typical)

| Component | RAM | CPU | Disk |
|-----------|-----|-----|------|
| GNS3 VM | 4 GB | 2 cores | 20 GB |
| Kali Linux | 2 GB | 2 cores | 25 GB |
| OPNsense | 2 GB | 2 cores | 8 GB |
| Metasploitable | 512 MB | 1 core | 8 GB |
| Ubuntu Log Server | 2 GB | 2 cores | 20 GB |
| **TOTAL** | **~11 GB** | **9 cores** | **~81 GB** |

### Expected Lab Performance

- **Startup Time**: 5-10 minutes
- **Attack Detection Latency**: < 1 second
- **Dashboard Update Frequency**: 2 seconds
- **Log Processing Rate**: 1000+ events/second

---

## 🚀 Next Steps & Enhancements

Once your basic lab is working, consider adding:

### Phase 2 Enhancements
- 🔮 **IDS/IPS**: Enable Suricata in OPNsense
- 🔮 **Email Alerts**: Configure SMTP notifications
- 🔮 **Traffic Graphs**: Visualize bandwidth usage
- 🔮 **Geo-IP Mapping**: Show attacker locations on map

### Phase 3: Advanced Features
- 🔮 **SIEM Integration**: Deploy Graylog or ELK stack
- 🔮 **Automated Response**: Block IPs after X failed attempts
- 🔮 **Honeypot**: Add decoy services
- 🔮 **Threat Intelligence**: Integrate IP reputation feeds

### Phase 4: Enterprise Scale
- 🔮 **Multiple Firewalls**: Add Cisco ASA, pfSense for comparison
- 🔮 **DMZ Network**: Add web server in DMZ
- 🔮 **VPN Access**: Configure remote access
- 🔮 **Load Balancing**: Add HAProxy

---

## 🤝 Contributing

Contributions are welcome! Please feel free to submit pull requests or open issues.

### How to Contribute

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 👤 Author

Created for educational purposes.

---

## 🙏 Acknowledgments

- **GNS3** - For the amazing network simulation platform
- **OPNsense** - For the excellent open-source firewall
- **Offensive Security** - For Kali Linux
- **Rapid7** - For Metasploitable
- **Ubuntu** - For the reliable server platform

---

## 📞 Support

Having issues? Check these resources:

1. **Documentation**: Read the guides in `docs/` folder
2. **Troubleshooting**: See the [Troubleshooting](#troubleshooting) section above
3. **Issues**: Open an issue on GitHub
4. **Community**: GNS3 Community Forums

---

## 📸 Screenshots

### Dashboard Overview
![Dashboard](docs/screenshots/dashboard.png)
*Real-time monitoring with attack detection*

### Topology View
![Topology](docs/screenshots/topology.png)
*Complete lab topology in GNS3*

### Attack Detection
![Attack](docs/screenshots/attack-detection.png)
*Port scan detection in action*

---

## 🎬 Quick Demo Script (5 Minutes)

Perfect for presentations:

1. **Show Topology** (30 seconds)
   - "Here's our complete security lab"

2. **Show Dashboard** (30 seconds)
   - Open http://192.168.50.10:5000
   - "Real-time monitoring of all firewall events"

3. **Normal Traffic** (1 minute)
   - `ping 192.168.2.100` from Kali
   - Show green logs (allowed)

4. **Port Scan** (2 minutes)
   - `nmap -p 1-1000 192.168.2.100`
   - Watch dashboard detect scan
   - Show statistics update

5. **Exploitation** (1 minute)
   - Run Metasploit exploit
   - Show detailed logging

6. **Review Stats** (30 seconds)
   - Top attackers
   - Top targeted ports
   - Attack patterns

**Total: 5 minutes, highly visual, impressive!**

---

## 🎯 Success Criteria

Your lab is fully working when:

- ✅ Dashboard loads at http://192.168.50.10:5000
- ✅ Kali can ping Metasploitable through firewall
- ✅ Logs appear in real-time during attacks
- ✅ Statistics update automatically
- ✅ Port scans are detected and logged
- ✅ Color coding works (red=blocked, green=allowed)
- ✅ Top attackers and ports display correctly
- ✅ All VMs communicate as expected

---

## ⏱️ Timeline Summary

| Phase | Task | Duration |
|-------|------|----------|
| 1 | Download VMs | 30-60 min |
| 2 | Install GNS3 & Import VMs | 30 min |
| 3 | Build GNS3 Topology | 30 min |
| 4 | Configure Network IPs | 45 min |
| 5 | Configure OPNsense | 30 min |
| 6 | Deploy Dashboard | 30 min |
| 7 | Test & Verify | 30 min |
| **TOTAL** | **Ready to Demo** | **3-4 hours** |

---

**Ready to start? Follow the [Quick Start](#quick-start) guide above!** 🚀

**Questions? Check the [Troubleshooting](#troubleshooting) section or open an issue!**

---

*Last Updated: November 10, 2025*
*Version: 1.0*

