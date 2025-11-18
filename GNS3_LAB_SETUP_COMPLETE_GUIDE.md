# 🎓 GNS3 Security Lab - Complete Setup Guide

**Version:** 1.0  
**Last Updated:** Current Date  
**Target Audience:** Students setting up the GNS3 Security Lab

---

## 📋 Table of Contents

1. [Prerequisites](#prerequisites)
2. [Download Required Images](#download-required-images)
3. [Convert Metasploitable to QEMU Format](#convert-metasploitable-to-qemu-format)
4. [Create GNS3 VM Templates](#create-gns3-vm-templates)
5. [Build Network Topology](#build-network-topology)
6. [Configure IOSv Router](#configure-iosv-router)
7. [Configure Kali Linux](#configure-kali-linux)
8. [Configure Metasploitable](#configure-metasploitable)
9. [Verify Connectivity](#verify-connectivity)
10. [Troubleshooting](#troubleshooting)

---

## 1. Prerequisites

### Required Software
- ✅ GNS3 2.2.49 or later installed
- ✅ GNS3 VM running and accessible
- ✅ VMware Workstation/Player or VirtualBox (for GNS3 VM)
- ✅ PowerShell (Windows) or Terminal (Linux/Mac)

### Required Images
- ✅ Kali Linux 2021.1 Live ISO
- ✅ Kali Linux persistence qcow2 (1 GB)
- ✅ Metasploitable 2 VMDK (will convert to QCOW2)
- ✅ Cisco IOSv image (qcow2)

### System Requirements
- **GNS3 VM RAM:** Minimum 4 GB (6 GB recommended)
- **Host RAM:** 8 GB minimum (16 GB recommended)
- **Disk Space:** 20 GB free for images and VMs

---

## 2. Download Required Images

### 2.1 Kali Linux 2021.1

**Live ISO:**
- **URL:** `https://old.kali.org/kali-images/kali-2021.1/`
- **File:** `kali-linux-2021.1-live-amd64.iso`
- **Size:** ~3 GB
- **SHA256:** Verify using the `SHA256SUMS` file in the same directory

**Persistence Disk:**
- **Source:** SourceForge (GNS3 marketplace may provide link)
- **File:** `kali-linux-persistence-1gb.qcow2`
- **Size:** 1 GB
- **Purpose:** Saves changes in Live mode

### 2.2 Metasploitable 2

**Download:**
- **URL:** `https://sourceforge.net/projects/metasploitable/files/Metasploitable2/`
- **File:** `Metasploitable2-Linux.zip` or similar
- **Extract:** You'll get a folder with `Metasploitable.vmdk` inside

**Location After Download:**
- Example: `C:\Users\YourName\Downloads\Metasploitable2-Linux\Metasploitable.vmdk`

### 2.3 Cisco IOSv

**Download:**
- Obtain from Cisco or your instructor
- **File:** `vios-adventerprisek9-m.spa.158-3.m2` (extracted to qcow2)
- **Format:** QCOW2

---

## 3. Convert Metasploitable to QEMU Format

### 3.1 Locate qemu-img Tool

**Windows (GNS3 Installation):**
```
C:\Program Files\GNS3\qemu-3.1.0\qemu-img.exe
```

**Linux/Mac:**
```bash
which qemu-img
# Usually: /usr/bin/qemu-img
```

### 3.2 Convert VMDK to QCOW2

**Windows PowerShell:**
```powershell
# Navigate to Metasploitable folder
cd "C:\Users\YourName\Downloads\Metasploitable2-Linux"

# Convert VMDK to QCOW2
& "C:\Program Files\GNS3\qemu-3.1.0\qemu-img.exe" convert -f vmdk -O qcow2 Metasploitable.vmdk metasploitable2.qcow2

# Create GNS3 images directory (if it doesn't exist)
New-Item -ItemType Directory -Force -Path "C:\GNS3\images\QEMU" | Out-Null

# Copy to GNS3 images folder
Copy-Item ".\metasploitable2.qcow2" "C:\GNS3\images\QEMU\"
```

**Linux/Mac:**
```bash
# Navigate to Metasploitable folder
cd ~/Downloads/Metasploitable2-Linux

# Convert VMDK to QCOW2
qemu-img convert -f vmdk -O qcow2 Metasploitable.vmdk metasploitable2.qcow2

# Create GNS3 images directory
mkdir -p ~/GNS3/images/QEMU

# Copy to GNS3 images folder
cp metasploitable2.qcow2 ~/GNS3/images/QEMU/
```

**Expected Output:**
- File created: `metasploitable2.qcow2` (approximately 2-3 GB)
- Location: `C:\GNS3\images\QEMU\metasploitable2.qcow2` (Windows) or `~/GNS3/images/QEMU/metasploitable2.qcow2` (Linux/Mac)

---

## 4. Create GNS3 VM Templates

### 4.1 Enable GNS3 VM

1. Open GNS3
2. Go to **`Edit → Preferences → GNS3 VM`**
3. Check **"Enable the GNS3 VM"**
4. Select your virtualization software (VMware/VirtualBox)
5. Verify GNS3 VM is **Running** (green status in toolbar)

### 4.2 Create Kali Linux Template

1. **`Edit → Preferences → QEMU → QEMU VMs → New`**
2. **Name:** `Kali Linux 2021.1`
3. **Server/Compute:** Select **`GNS3 VM (GNS3 GENERICA)`** ⚠️ **IMPORTANT**
4. **Type:** QEMU VM
5. **RAM:** `2048 MB` (or 4096 MB if GNS3 VM has enough RAM)
6. **CPUs:** `1` or `2`
7. **Console type:** `VNC` ⚠️ **Required for graphical boot**
8. **Hard disks:**
   - **Disk image (hda):** Browse to `kali-linux-persistence-1gb.qcow2`
   - **Disk interface:** `ide`
9. **CD/DVD image:** Browse to `kali-linux-2021.1-live-amd64.iso`
10. **Network:**
    - **Adapters:** `1` (you can add more later)
    - **Type:** `e1000` or `virtio-net`
11. Click **Finish**

### 4.3 Create Metasploitable Template

1. **`Edit → Preferences → QEMU → QEMU VMs → New`**
2. **Name:** `Metasploitable2`
3. **Server/Compute:** Select **`GNS3 VM (GNS3 GENERICA)`** ⚠️ **IMPORTANT**
4. **Type:** QEMU VM
5. **RAM:** `1024 MB` (512 MB minimum)
6. **CPUs:** `1`
7. **Console type:** `telnet` (text console is fine)
8. **Hard disks:**
   - **Disk image (hda):** Browse to `metasploitable2.qcow2` (the one you converted)
   - **Disk interface:** `ide`
9. **Network:**
    - **Adapters:** `1`
    - **Type:** `e1000` or `virtio-net`
10. Click **Finish**

### 4.4 Create IOSv Template (if not already done)

1. **`Edit → Preferences → QEMU → QEMU VMs → New`**
2. **Name:** `Cisco IOSv`
3. **Server/Compute:** Select **`GNS3 VM (GNS3 GENERICA)`**
4. **Type:** QEMU VM
5. **RAM:** `768 MB`
6. **CPUs:** `1`
7. **Console type:** `telnet`
8. **Hard disks:**
   - **Disk image (hda):** Browse to your IOSv qcow2 file
9. **Network:**
    - **Adapters:** `3` (for our topology)
    - **Type:** `virtio-net`
10. Click **Finish**

---

## 5. Build Network Topology

### 5.1 Create New Project

1. **`File → New Blank Project`**
2. **Name:** `Security_Lab`
3. **Save** the project

### 5.2 Add Devices to Workspace

**Add from left panel:**
- 1x **Cisco IOSv** router
- 1x **Kali Linux 2021.1** VM
- 1x **Metasploitable2** VM
- 2x **Ethernet Switch** (built-in)
- 1x **NAT** node (Cloud/NAT)

### 5.3 Make Connections

**⚠️ IMPORTANT: All devices must be on the same compute server!**

**Connection Plan:**
```
Internet Side:
NAT-INTERNET ↔ Switch2 ↔ IOSv GigabitEthernet0/2

Kali LAN:
IOSv GigabitEthernet0/0 ↔ Switch3 ↔ Kali eth0

Metasploitable LAN:
IOSv GigabitEthernet0/1 ↔ Metasploitable eth0
```

**Steps:**
1. Connect **NAT-INTERNET** to **Switch2**
2. Connect **Switch2** to **IOSv** interface **Gi0/2**
3. Connect **IOSv** interface **Gi0/0** to **Switch3**
4. Connect **Switch3** to **Kali** interface **eth0**
5. Connect **IOSv** interface **Gi0/1** to **Metasploitable** interface **eth0**

**Verify in Servers Summary:**
- All nodes should show under **`GNS3 VM (GNS3 GENERICA)`**
- If any node is on a different server, you cannot connect them directly

---

## 6. Configure IOSv Router

### 6.1 Start the Router

1. Right-click **IOSv** → **Start**
2. Wait for boot (30-60 seconds)
3. Right-click **IOSv** → **Console**
4. Press **Enter** to get to the prompt

### 6.2 Apply Configuration

**⚠️ CONFIGURE ROUTER FIRST - This is critical!**

Copy and paste this entire configuration:

```cisco
conf t
 hostname R-SECURITY-LAB
 no ip domain-lookup
 ip cef

!
interface GigabitEthernet0/0
 description LAN-KALI
 ip address 10.0.20.1 255.255.255.0
 ip nat inside
 no shutdown
!
interface GigabitEthernet0/1
 description LAN-METASPLOITABLE
 ip address 10.0.10.1 255.255.255.0
 ip nat inside
 no shutdown
!
interface GigabitEthernet0/2
 description UPLINK-INTERNET
 ip address 192.168.122.2 255.255.255.0
 ip nat outside
 no shutdown
!
access-list 10 permit 10.0.10.0 0.0.0.255
access-list 10 permit 10.0.20.0 0.0.0.255
!
ip nat inside source list 10 interface GigabitEthernet0/2 overload
!
ip route 0.0.0.0 0.0.0.0 192.168.122.1
end
write memory
```

### 6.3 Verify Router Configuration

```cisco
show ip interface brief
```

**Expected Output:**
```
Interface                  IP-Address      OK? Method Status                Protocol
GigabitEthernet0/0         10.0.20.1       YES manual up                    up
GigabitEthernet0/1         10.0.10.1       YES manual up                    up
GigabitEthernet0/2         192.168.122.2   YES manual up                    up
```

**Test Internet Connectivity:**
```cisco
ping 192.168.122.1
ping 8.8.8.8
```

Both pings should succeed.

---

## 7. Configure Kali Linux

### 7.1 Start Kali

1. Right-click **Kali** → **Start**
2. Wait for boot (1-2 minutes)
3. Right-click **Kali** → **Console** (VNC window should open)
4. In boot menu, select **"Live (amd64)"** or **"Live system (persistence)"**
5. Press **Enter** and wait for desktop to load

### 7.2 Configure Network (Temporary)

**Open terminal in Kali and run:**

```bash
# Find interface name
ip link show

# Set IP address (assuming eth0)
sudo ip addr flush dev eth0
sudo ip addr add 10.0.20.10/24 dev eth0
sudo ip link set eth0 up

# Add default route
sudo ip route add default via 10.0.20.1 dev eth0

# Set DNS
echo "nameserver 8.8.8.8" | sudo tee /etc/resolv.conf
```

### 7.3 Verify Network Configuration

```bash
# Check IP
ip addr show eth0

# Test connectivity
ping -c 3 10.0.20.1        # Ping router gateway
ping -c 3 8.8.8.8          # Ping Internet
```

**Expected Output:**
- `inet 10.0.20.10/24` should be visible
- Both pings should succeed

### 7.4 Make Network Configuration Persistent

**⚠️ This step saves the configuration across reboots (requires persistence disk)**

```bash
# Edit network interfaces file
sudo nano /etc/network/interfaces
```

**Add these lines:**
```
auto eth0
iface eth0 inet static
    address 10.0.20.10
    netmask 255.255.255.0
    gateway 10.0.20.1
    dns-nameservers 8.8.8.8
```

**Save:** `Ctrl+X`, then `Y`, then `Enter`

**Apply configuration:**
```bash
sudo ifdown eth0 && sudo ifup eth0
```

**Verify persistence:** Reboot Kali and check if IP is still configured.

---

## 8. Configure Metasploitable

### 8.1 Start Metasploitable

1. Right-click **Metasploitable** → **Start**
2. Wait for boot (30-60 seconds)
3. Right-click **Metasploitable** → **Console**

### 8.2 Login

**Default Credentials:**
- **Username:** `msfadmin`
- **Password:** `msfadmin`

### 8.3 Configure Network

```bash
# Edit network interfaces
sudo nano /etc/network/interfaces
```

**Find the `eth0` section and replace with:**
```
auto eth0
iface eth0 inet static
    address 10.0.10.10
    netmask 255.255.255.0
    gateway 10.0.10.1
```

**Save:** `Ctrl+X`, then `Y`, then `Enter`

**Restart networking:**
```bash
sudo /etc/init.d/networking restart
# Or:
sudo ifdown eth0 && sudo ifup eth0
```

### 8.4 Verify Network Configuration

```bash
# Check IP
ifconfig eth0

# Test connectivity
ping -c 3 10.0.10.1        # Ping router gateway
ping -c 3 10.0.20.10       # Ping Kali
ping -c 3 8.8.8.8          # Ping Internet
```

**Expected Output:**
- `inet addr:10.0.10.10` should be visible
- All pings should succeed

---

## 9. Verify Connectivity

### 9.1 From Kali

```bash
# Ping Metasploitable
ping -c 3 10.0.10.10

# Ping router
ping -c 3 10.0.20.1

# Ping Internet
ping -c 3 8.8.8.8
```

### 9.2 From Metasploitable

```bash
# Ping Kali
ping -c 3 10.0.20.10

# Ping router
ping -c 3 10.0.10.1

# Ping Internet
ping -c 3 8.8.8.8
```

### 9.3 From Router

```cisco
# Ping Kali
ping 10.0.20.10

# Ping Metasploitable
ping 10.0.10.10

# Ping Internet
ping 8.8.8.8
```

**All pings should succeed!** ✅

---

## 10. Troubleshooting

### Problem: "Invalid gateway" error in Kali

**Solution:**
1. Verify router is configured and interfaces are `up/up`
2. Check that Kali's IP is on the same subnet as router interface
3. Test ping to gateway BEFORE adding default route:
   ```bash
   ping 10.0.20.1
   ```
4. If ping fails, check GNS3 topology connections

### Problem: Kali IP address disappears after setting it

**Solution:**
1. Check if NetworkManager is running:
   ```bash
   sudo systemctl status NetworkManager
   ```
2. If running, stop it temporarily:
   ```bash
   sudo systemctl stop NetworkManager
   ```
3. Set IP again using `ip addr add` commands
4. Or use NetworkManager to configure:
   ```bash
   sudo nmcli connection modify "Wired connection 1" ipv4.addresses 10.0.20.10/24
   sudo nmcli connection modify "Wired connection 1" ipv4.gateway 10.0.20.1
   sudo nmcli connection modify "Wired connection 1" ipv4.method manual
   sudo nmcli connection up "Wired connection 1"
   ```

### Problem: Cannot connect nodes in GNS3

**Solution:**
1. Check **Servers Summary** panel - all nodes must be on the **same compute server**
2. If nodes are on different servers, you cannot connect them directly
3. Move all nodes to `GNS3 VM (GNS3 GENERICA)` by:
   - Stopping the node
   - Right-click → Change server/compute → Select `GNS3 VM (GNS3 GENERICA)`

### Problem: Kali won't boot from Live ISO

**Solution:**
1. Verify console type is **VNC** (not telnet)
2. Increase RAM to at least 2048 MB
3. Check GNS3 VM has enough free RAM
4. Try booting with "Live (failsafe)" option

### Problem: Router cannot ping Internet

**Solution:**
1. Verify NAT-INTERNET is connected to router's outside interface
2. Check router's default route:
   ```cisco
   show ip route
   ```
3. Verify NAT-INTERNET gateway IP (usually `192.168.122.1`)
4. Test ping to NAT gateway first:
   ```cisco
   ping 192.168.122.1
   ```

### Problem: Metasploitable network configuration doesn't persist

**Solution:**
1. Verify `/etc/network/interfaces` file is saved correctly
2. Check file permissions:
   ```bash
   ls -l /etc/network/interfaces
   ```
3. Restart networking service:
   ```bash
   sudo /etc/init.d/networking restart
   ```

---

## 📚 Quick Reference

### IP Address Summary

| Device | Interface | IP Address | Gateway | Subnet |
|--------|-----------|------------|---------|--------|
| IOSv | Gi0/0 | 10.0.20.1 | - | 10.0.20.0/24 |
| IOSv | Gi0/1 | 10.0.10.1 | - | 10.0.10.0/24 |
| IOSv | Gi0/2 | 192.168.122.2 | 192.168.122.1 | 192.168.122.0/24 |
| Kali | eth0 | 10.0.20.10 | 10.0.20.1 | 10.0.20.0/24 |
| Metasploitable | eth0 | 10.0.10.10 | 10.0.10.1 | 10.0.10.0/24 |

### Default Credentials

| System | Username | Password |
|--------|----------|----------|
| Kali Linux | kali | kali |
| Metasploitable 2 | msfadmin | msfadmin |
| IOSv Router | (none) | (none) |

### Useful Commands

**Kali:**
```bash
ip addr show              # Show IP addresses
ip route show             # Show routing table
ping -c 3 10.0.10.10      # Ping Metasploitable
```

**Metasploitable:**
```bash
ifconfig                  # Show IP addresses
route -n                  # Show routing table
ping -c 3 10.0.20.10      # Ping Kali
```

**IOSv Router:**
```cisco
show ip interface brief   # Show interface status
show ip route             # Show routing table
ping 10.0.20.10           # Ping Kali
```

---

## ✅ Setup Checklist

- [ ] All images downloaded and verified
- [ ] Metasploitable converted to QCOW2
- [ ] GNS3 VM enabled and running
- [ ] All VM templates created on `GNS3 VM (GNS3 GENERICA)`
- [ ] Network topology built and connected
- [ ] IOSv router configured and tested
- [ ] Kali Linux configured and tested
- [ ] Metasploitable configured and tested
- [ ] End-to-end connectivity verified
- [ ] Network configurations made persistent
- [ ] Project saved

---

**Congratulations!** 🎉 Your GNS3 Security Lab is now ready for security testing exercises!

**Next Steps:**
- Run your first Nmap scan from Kali to Metasploitable
- Explore Metasploitable's vulnerable services
- Begin security testing exercises

---

**Document Version:** 1.0  
**Last Updated:** Current Date  
**Maintained by:** GNS3 Security Lab Team



