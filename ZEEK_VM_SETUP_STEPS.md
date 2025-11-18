# 🔍 Zeek VM Setup Steps - GNS3 QEMU

**Quick step-by-step guide to create and configure Zeek monitoring VM in GNS3**

---

## 📋 Overview

**Important:** Zeek is **software**, not a VM image. You need to:
1. Download **Ubuntu Server ISO**
2. Create a **QEMU VM** in GNS3 using Ubuntu Server
3. **Install Ubuntu Server** on the VM
4. **Install Zeek software** on the Ubuntu VM

---

## Step 1: Download Ubuntu Server ISO

### 1.1 Download Ubuntu Server 22.04 LTS

**URL:** `https://ubuntu.com/download/server`

**Direct download link:**
- **File:** `ubuntu-22.04.5-live-server-amd64.iso`
- **Size:** ~1.5 GB
- **SHA256:** Verify checksum after download

**Alternative (if link doesn't work):**
- Go to: `https://releases.ubuntu.com/22.04/`
- Download: `ubuntu-22.04.5-live-server-amd64.iso`

**Save location:** `C:\Users\RobertoSrelz\Downloads\` (or your Downloads folder)

---

## Step 2: Create QEMU VM Template in GNS3

### 2.1 Open GNS3 Preferences

1. Open **GNS3**
2. Go to **`Edit → Preferences…`**
3. In left panel, expand **`QEMU`**
4. Click **`QEMU VMs`**

### 2.2 Create New QEMU VM

1. Click **`New`** button
2. **Name:** `Ubuntu Zeek Monitor`
3. Click **`Next`**

### 2.3 Select Server/Compute

**⚠️ CRITICAL:** Select **`GNS3 VM (GNS3 GENERICA)`**

- Choose: **"Run this Qemu VM on the GNS3 VM"**
- **NOT** "Run this Qemu VM on my local computer"
- Click **`Next`**

### 2.4 Configure RAM and CPU

- **RAM:** `4096 MB` (4 GB) - Minimum 2048 MB
- **CPUs:** `2` (4 recommended if available)
- Click **`Next`**

### 2.5 Configure Disk

- **Option:** Select **"New image"**
- **Size:** `20 GB` (minimum) or `50 GB` (recommended for logs)
- **Format:** `qcow2` (default)
- **Location:** Will be created automatically in GNS3 images folder
- Click **`Next`**

### 2.6 Configure CD/DVD

- **CD/DVD image:** Click **`Browse`**
- Navigate to: `C:\Users\RobertoSrelz\Downloads\ubuntu-22.04.5-live-server-amd64.iso`
- Select the ISO file
- Click **`Next`**

### 2.7 Configure Network

- **Adapters:** `2` (one for management, one for monitoring)
- **Type:** `virtio-net` or `e1000` (both work)
- Click **`Next`**

### 2.8 Configure Console

- **Console type:** `VNC` (for graphical installation)
- Click **`Next`**

### 2.9 Review and Finish

- Review all settings
- Click **`Finish`**
- Click **`OK`** to close Preferences

**✅ Template created!**

---

## Step 3: Add VM to Project and Install Ubuntu

### 3.1 Add VM to GNS3 Project

1. In your GNS3 project, find **`Ubuntu Zeek Monitor`** in the left device panel
2. **Drag** it onto the workspace
3. **Connect** it to your network topology:
   - **eth0** → Connect to Switch4 (or your monitoring switch)
   - **eth1** → Will be used for monitoring (promiscuous mode)

### 3.2 Start the VM

1. **Right-click** on `Ubuntu Zeek Monitor` → **`Start`**
2. Wait for boot (30-60 seconds)
3. **Right-click** on `Ubuntu Zeek Monitor` → **`Console`**
4. VNC window should open showing Ubuntu installer

### 3.3 Install Ubuntu Server

**Follow the installation wizard:**

1. **Language:** English (or your preference)
2. **Keyboard:** Your keyboard layout
3. **Network:**
   - **eth0** will be detected
   - Configure during installation OR after (we'll configure after)
4. **Storage:**
   - Select **"Use an entire disk"**
   - Choose the disk (should be only one)
   - Confirm installation
5. **Profile:**
   - **Your name:** `zeek`
   - **Your server's name:** `zeek-monitor`
   - **Username:** `zeek`
   - **Password:** `zeek123` (or your choice - remember it!)
   - **Confirm password:** (same)
6. **SSH Setup:**
   - ✅ **Install OpenSSH server** (important!)
   - Leave other options as default
7. **Snaps:** Skip or install as needed
8. **Installation:** Wait for installation to complete (5-10 minutes)
9. **Reboot:** System will reboot automatically

### 3.4 First Boot and Login

1. After reboot, you'll see login prompt
2. **Username:** `zeek`
3. **Password:** `zeek123` (or what you set)
4. You should see command prompt: `zeek@zeek-monitor:~$`

**✅ Ubuntu Server installed!**

---

## Step 4: Configure Network

### 4.1 Check Network Interfaces

```bash
# List network interfaces
ip addr show
```

**You should see:**
- `eth0` - Management interface
- `eth1` - Monitoring interface

### 4.2 Configure Management Interface (eth0)

```bash
# Edit network configuration
sudo nano /etc/netplan/00-installer-config.yaml
```

**Replace content with:**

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
      # Leave unconfigured for promiscuous mode
```

**Save:** `Ctrl+X`, then `Y`, then `Enter`

**Apply configuration:**

```bash
sudo netplan apply
```

**Verify:**

```bash
ip addr show eth0
# Should show: inet 10.0.30.10/24
```

### 4.3 Test Connectivity

```bash
# Ping router
ping -c 3 10.0.30.1

# Ping Internet
ping -c 3 8.8.8.8
```

**Both should work!**

---

## Step 5: Install Zeek

### 5.1 Update System

```bash
# Update package list
sudo apt update

# Upgrade system
sudo apt upgrade -y
```

### 5.2 Install Build Tools

```bash
# Install essential tools and dependencies
sudo apt install -y curl wget vim net-tools tcpdump cmake make gcc g++ flex bison libpcap-dev libssl-dev python3 python3-dev swig zlib1g-dev
```

### 5.3 Install Zeek from Repository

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

**Expected output:**
```
zeek version 6.0.0
```

**✅ Zeek installed!**

---

## Step 6: Configure Zeek

### 6.1 Create Zeek Configuration

```bash
# Create site-specific configuration directory
sudo mkdir -p /opt/zeek/share/zeek/site
sudo mkdir -p /opt/zeek/logs
```

### 6.2 Create local.zeek Configuration

```bash
sudo nano /opt/zeek/share/zeek/site/local.zeek
```

**Add this configuration:**

```zeek
# Zeek local configuration for GNS3 Security Lab

# Network interface to monitor
# eth1 will be used for monitoring
redef interfaces += "eth1";

# Log directory
redef Log::default_logdir = "/opt/zeek/logs";

# Load base protocols
@load base/protocols/conn
@load base/protocols/dhcp
@load base/protocols/dns
@load base/protocols/ftp
@load base/protocols/http
@load base/protocols/ssh
@load base/protocols/ssl
@load base/files/extract
@load base/frameworks/notice
@load base/frameworks/signatures

# Local network configuration
redef Site::local_nets = {
    10.0.0.0/8,
    192.168.0.0/16
};

# Log rotation
redef Log::default_rotation_interval = 1 day;
```

**Save:** `Ctrl+X`, then `Y`, then `Enter`

### 6.3 Initialize Zeek

```bash
# Navigate to Zeek directory
cd /opt/zeek

# Initialize Zeek
sudo /opt/zeek/bin/zeekctl install

# Check status
sudo /opt/zeek/bin/zeekctl status
```

---

## Step 7: Configure Network Monitoring

### 7.1 Set Monitoring Interface to Promiscuous Mode

```bash
# Set eth1 to promiscuous mode
sudo ip link set eth1 promisc on

# Verify
ip link show eth1
# Should show: PROMISC
```

### 7.2 Verify Network Tap is Connected

**In GNS3:**
- Make sure **eth1** of Zeek VM is connected to your monitoring switch
- The switch should be connected to both Kali and Metasploitable networks

---

## Step 8: Start Zeek and Test

### 8.1 Start Zeek

```bash
# Start Zeek
sudo /opt/zeek/bin/zeekctl start

# Check status
sudo /opt/zeek/bin/zeekctl status
```

**Expected output:**
```
Name         Type       Host          Status    Pid    Started
zeek         standalone localhost     running   12345  01 Jan 00:00:00
```

### 8.2 Generate Test Traffic

**From Kali:**
```bash
# Ping Metasploitable
ping -c 5 10.0.10.10

# Make HTTP request
curl http://10.0.10.10
```

### 8.3 Verify Logs

**On Zeek VM:**
```bash
# View connection log
sudo tail -20 /opt/zeek/logs/current/conn.log

# View HTTP log
sudo tail -20 /opt/zeek/logs/current/http.log
```

**You should see entries for the ping and HTTP requests!**

**✅ Zeek is working!**

---

## ✅ Checklist

- [ ] Ubuntu Server ISO downloaded
- [ ] QEMU VM template created in GNS3
- [ ] VM added to project and connected
- [ ] Ubuntu Server installed
- [ ] Network configured (eth0: 10.0.30.10/24)
- [ ] Zeek installed and verified
- [ ] Zeek configured (local.zeek created)
- [ ] Monitoring interface (eth1) set to promiscuous mode
- [ ] Zeek started and running
- [ ] Test traffic generated
- [ ] Logs verified

---

## 🐛 Troubleshooting

### Problem: Cannot find Ubuntu ISO

**Solution:**
- Verify download completed
- Check file location: `C:\Users\RobertoSrelz\Downloads\`
- Re-download if needed

### Problem: VM won't boot

**Solution:**
- Check CD/DVD image is selected in VM settings
- Verify ISO file is not corrupted
- Try re-creating the VM template

### Problem: Network not working

**Solution:**
- Verify router interface Gi0/3 is configured: `10.0.30.1/24`
- Check netplan configuration syntax
- Run: `sudo netplan apply`
- Check: `ip addr show`

### Problem: Zeek not capturing traffic

**Solution:**
- Verify eth1 is in promiscuous mode: `ip link show eth1`
- Check interface name in local.zeek matches actual interface
- Verify network tap is connected in GNS3
- Test with tcpdump: `sudo tcpdump -i eth1 -n`

### Problem: Permission denied accessing logs

**Solution:**
```bash
sudo chmod -R 755 /opt/zeek/logs
```

---

## 📚 Next Steps

After Zeek is running:

1. **Configure router** with monitoring interface (see `configs/iosv_zeek_config.txt`)
2. **Test with attacks** from Kali to Metasploitable
3. **Analyze logs** using commands in `ZEEK_QUICK_REFERENCE.md`
4. **Complete student exercises** from `ZEEK_INTEGRATION_GUIDE.md`

---

**Document Version:** 1.0  
**Last Updated:** Current Date


