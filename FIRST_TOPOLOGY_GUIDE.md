# Your First GNS3 Topology - Step by Step

**Purpose:** Build and test basic network connectivity

---

## ✅ **What You've Done So Far:**

```
Current topology:
    [Switch]
     /     \
[Kali]   [Metasploitable]
```

**Great start!** Now let's add internet and test connectivity.

---

## 🎯 **NEXT STEPS**

### **Step 1: Add Internet Access (NAT Cloud)**

**Purpose:** Give your VMs internet connectivity

**In GNS3:**

1. Look in **left sidebar** → Find section: **"End devices"**
2. Find icon: **"NAT"** or **"Cloud"** with NAT label
3. **Drag NAT cloud** to the **top** of your canvas (above the switch)

**Your topology now:**
```
    [NAT Cloud]
         |
      (add link)
         ↓
    [Switch]
     /     \
[Kali]   [Metasploitable]
```

---

### **Step 2: Connect NAT to Switch**

**Create the link:**

1. Click the **"Add a link"** button in toolbar (looks like a cable)
2. Click on the **NAT cloud**
3. Click on the **Switch**
4. Dialog may appear asking which adapter:
   - For NAT: Choose **"nat0"** or first available
   - For Switch: Choose any port (e.g., **"Ethernet0"**)
5. Link appears as a line connecting them

**Topology complete:**
```
    [NAT Cloud]
         |
    [Switch]
     /     \
[Kali]   [Metasploitable]
```

---

### **Step 3: Start All Devices**

**Power everything on:**

1. **Right-click on empty canvas** (not on a device)
2. Select: **"Start all nodes"**
3. Wait 2-3 minutes for everything to boot

**Or start individually:**
- Right-click NAT → Start
- Right-click Switch → Start
- Right-click Kali → Start
- Right-click Metasploitable → Start

**Success indicators:**
- ✅ Green play icons appear on devices
- ✅ No red error symbols
- ✅ Console messages show devices starting

---

### **Step 4: Open Kali Console**

**Access Kali Linux:**

1. **Right-click** on Kali icon
2. Select: **"Console"**
3. VMware window opens showing Kali VM
4. Wait for boot (1-2 minutes)
5. **Login:**
   - Username: `kali`
   - Password: `kali`
6. Desktop loads

---

### **Step 5: Check Kali's IP Address**

**In Kali desktop:**

1. **Open Terminal** (click terminal icon in top bar)
2. Type: `ip addr show eth0`
   - Or: `ifconfig eth0`
3. **Look for IP address** - should be something like:
   ```
   inet 192.168.xxx.xxx
   ```
4. **Write down this IP** (you'll need it!)

**Example output:**
```
eth0: <BROADCAST,MULTICAST,UP,LOWER_UP>
    inet 192.168.136.128/24
         ↑ This is Kali's IP!
```

---

### **Step 6: Open Metasploitable Console**

**Access Metasploitable:**

1. **Right-click** on Metasploitable icon in GNS3
2. Select: **"Console"**
3. VMware window opens
4. Wait for boot (30-60 seconds)
5. **Login:**
   - Username: `msfadmin`
   - Password: `msfadmin`
6. Command prompt appears (text only, no GUI)

---

### **Step 7: Check Metasploitable's IP Address**

**In Metasploitable console:**

1. Type: `ifconfig eth0`
   - Or: `ip addr show eth0`
2. **Look for IP address:**
   ```
   inet addr:192.168.xxx.xxx
   ```
3. **Write down this IP!**

---

### **Step 8: Test Connectivity - Ping Between VMs**

**From Kali Terminal:**

1. Ping Metasploitable: `ping [Metasploitable_IP]`
   - Example: `ping 192.168.122.129` (Basic NAT)
   - OR: `ping 192.168.136.129` (VMware NAT)
2. **You should see replies!**
   ```
   64 bytes from 192.168.xxx.129: icmp_seq=1 ttl=64 time=0.5 ms
   64 bytes from 192.168.xxx.129: icmp_seq=2 ttl=64 time=0.3 ms
   ```
3. Press **Ctrl+C** to stop ping

**Success = Both VMs can communicate!** ✅

**Note:** Both network ranges work - just ensure both VMs are on the same range!

---

### **Step 9: Test Internet Access**

**From Kali Terminal:**

1. Ping Google DNS: `ping 8.8.8.8`
2. **Should see replies!**
3. Press Ctrl+C to stop

**Test DNS:**
4. Try: `ping google.com`
5. Should resolve and ping

**Success = Internet works!** ✅

---

### **Step 10: Quick Nmap Scan (First Attack!)**

**From Kali Terminal:**

Let's do your first scan of Metasploitable:

1. Type: `nmap [Metasploitable_IP]`
   - Example: `nmap 192.168.122.129` (Basic NAT)
   - OR: `nmap 192.168.136.129` (VMware NAT)

2. **You should see open ports!**
   ```
   PORT     STATE SERVICE
   21/tcp   open  ftp
   22/tcp   open  ssh
   23/tcp   open  telnet
   25/tcp   open  smtp
   80/tcp   open  http
   ... many more!
   ```

**This proves:**
- ✅ Network works
- ✅ VMs can communicate
- ✅ Metasploitable is vulnerable (as intended!)
- ✅ Your lab is working!

---

### **Step 11: Save Your Project**

**Don't lose your work!**

1. In GNS3: **File** → **Save**
2. Or: **Ctrl+S**
3. Project is saved with all connections

---

### **Step 12: Stop All Devices (When Done)**

**Clean shutdown:**

1. **Right-click on canvas**
2. Select: **"Stop all nodes"**
3. Wait for everything to shut down
4. Or stop individually: Right-click device → Stop

---

## 🎉 **SUCCESS CRITERIA**

After completing these steps, you should have:

- ✅ Complete basic topology
- ✅ All devices connected
- ✅ All devices started
- ✅ IP addresses assigned (automatic DHCP)
- ✅ Kali can ping Metasploitable
- ✅ Both VMs have internet access
- ✅ Nmap scan shows Metasploitable vulnerabilities
- ✅ Project saved

**Congratulations! Your GNS3 security lab is working!** 🎊

---

## 📊 **What Your Network Looks Like:**

**Example with Basic NAT (192.168.122.x):**
```
    [NAT Cloud] (Internet)
  192.168.122.2
         |
         | (Linux bridge - virbr0)
         |
    [Switch] (Layer 2)
         |
    +----+----+
    |         |
[Kali]   [Metasploitable]
192.168  192.168
.122.128 .122.129
(example IPs)
```

**Example with VMware NAT (192.168.136.x):**
```
    [NAT Cloud] (Internet)
  192.168.136.2
         |
         | (VMnet8 - VMware NAT)
         |
    [Switch] (Layer 2)
         |
    +----+----+
    |         |
[Kali]   [Metasploitable]
192.168  192.168
.136.128 .136.129
(example IPs)
```

---

## 🎯 **Expected IP Ranges**

**Your VMs will get IPs in one of these ranges:**

### **Basic NAT (Default):**
- **Network:** 192.168.122.0/24
- **Gateway:** 192.168.122.1 or 192.168.122.2
- **Typical range:** .128 - .254
- **Status:** ✅ Valid - Default GNS3 NAT

### **VMware NAT (Multiadapter):**
- **Network:** 192.168.136.0/24
- **Gateway:** 192.168.136.2
- **Typical range:** .128 - .254
- **Status:** ✅ Valid - VMware integration

**Both ranges are valid!** The important thing is:
- ✅ All devices must be on the **same network range**
- ✅ Gateway must be reachable
- ✅ Internet access works

**Note down your actual IPs for reference!**

---

## 🧪 **Quick Tests to Run**

### **Test 1: Ping Test**
```bash
# From Kali
ping [Metasploitable_IP]   # Should work ✅
ping 8.8.8.8               # Should work ✅
ping google.com            # Should work ✅
```

### **Test 2: Nmap Scan**
```bash
# From Kali - Quick scan
nmap [Metasploitable_IP]

# From Kali - Detailed scan
nmap -sV [Metasploitable_IP]
```

### **Test 3: SSH Connection**
```bash
# From Kali - Try to SSH to Metasploitable
ssh msfadmin@[Metasploitable_IP]
# Password: msfadmin

# If connects: ✅ Network working perfectly!
```

### **Test 4: Web Browser**
```bash
# In Kali desktop, open Firefox
# Navigate to: http://[Metasploitable_IP]

# Should see: "Metasploitable2 - Linux" web page ✅
```

---

## 🚀 **Next Steps After Basic Topology Works**

### **Immediate Next:**

1. **Experiment with scans:**
   - Try different nmap scans
   - Explore Metasploitable services
   - Practice basic reconnaissance

2. **Document your findings:**
   - Note IP addresses
   - List discovered services
   - Keep a lab journal

### **Short-term (This Week):**

3. **Create OPNsense Firewall VM:**
   - Install from ISO
   - Add to topology between networks
   - Segment your network

4. **Create Ubuntu Log Server:**
   - Install from ISO
   - Configure for logging
   - Deploy monitoring dashboard

5. **Build complete topology:**
   - Add firewall for segmentation
   - Create separate attack/victim networks
   - Add log server for monitoring

---

## 📝 **Topology Evolution**

### **Phase 1: Basic (What You Have Now)**
```
[NAT] → [Switch] → [Kali + Metasploitable]
```
**Purpose:** Test connectivity  
**Status:** ✅ Complete!

### **Phase 2: With Firewall (Next)**
```
[NAT] → [OPNsense FW] → [Switch] → [Kali + Metasploitable]
```
**Purpose:** Add security layer  
**Status:** ⏳ Coming next

### **Phase 3: Segmented (Final)**
```
              [NAT/Internet]
                    |
              [OPNsense FW]
               (3 interfaces)
                    |
    +---------------+---------------+
    |               |               |
[Mgmt Net]    [Attack Net]    [Victim Net]
    |               |               |
[Ubuntu Log]    [Kali]      [Metasploitable]
```
**Purpose:** Full security lab  
**Status:** ⏳ Final goal

---

## 🎓 **Learning Objectives Achieved**

By completing this basic topology, you've learned:

- ✅ How to add devices to GNS3 canvas
- ✅ How to create links between devices
- ✅ How to start/stop devices
- ✅ How to access device consoles
- ✅ How to check network configuration
- ✅ How to test connectivity
- ✅ How to run basic scans
- ✅ How to save projects

**Solid foundation!** 🏆

---

## 💾 **Save Your Work**

**Before closing GNS3:**

1. **File → Save** (or Ctrl+S)
2. Give project a name (e.g., "Security Lab - Basic")
3. Project saved to: `%USERPROFILE%\GNS3\projects\`

**To reopen later:**
- File → Open Project
- Select your saved project
- All devices and connections restored!

---

## 🎯 **Quick Commands Reference**

### **In Kali (once logged in):**
```bash
# Check network
ip addr show eth0
ifconfig eth0

# Test connectivity
ping [IP]
ping 8.8.8.8
ping google.com

# Scan Metasploitable
nmap [Metasploitable_IP]
nmap -sV [Metasploitable_IP]      # Service version detection
nmap -A [Metasploitable_IP]       # Aggressive scan

# SSH to Metasploitable
ssh msfadmin@[Metasploitable_IP]
```

### **In Metasploitable (once logged in):**
```bash
# Check network
ifconfig
ip addr

# Check services
netstat -tuln     # See listening ports
ps aux            # See running processes
```

---

## 🎉 **Congratulations!**

**You've successfully:**
- ✅ Set up GNS3
- ✅ Imported VMs
- ✅ Created topology
- ✅ Connected devices
- ✅ Basic lab is working!

**This is a major milestone!** 🏆

---

**Next:** Run some tests and we'll move to Phase 2 (adding the firewall)!

---

**Created:** November 13, 2025  
**Status:** Basic topology complete  
**Next Phase:** Network segmentation with firewall


