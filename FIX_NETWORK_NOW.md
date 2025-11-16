# 🔧 Fix Network Connectivity - Quick Action Guide

**Date:** Current Session  
**Understanding:** GNS3 NAT can use different network ranges  
**Important:** Both ranges are valid - ensure all devices use the same range!

---

## 📋 **Understanding NAT Network Ranges**

**GNS3 NAT can use two different network ranges:**

| Network Range | NAT Type | Interface | Status |
|--------------|----------|-----------|--------|
| **192.168.122.0/24** | Basic NAT | Linux bridge (virbr0) | ✅ Valid - Default |
| **192.168.136.0/24** | VMware NAT | VMware vmnet8 | ✅ Valid - Multiadapter |

**Both are correct!** The key is:
- ✅ All devices must be on the **same network range**
- ✅ If devices are on different ranges, they can't communicate

---

## ⚡ **QUICK FIX (5 Minutes)**

### **Step 1: Open Your GNS3 Project**

1. In GNS3 window, go to: **File** → **Open Project**
2. Select your saved project (or use **File** → **Recent Projects**)
3. Wait for topology to load

---

### **Step 2: Check Current NAT Configuration**

**Option A: If you have a NAT cloud in your topology:**

1. **Right-click** on the NAT cloud icon
2. Select: **"Configure"** or **"Properties"**
3. Look for: **"Interfaces"** or **"Network Adapter"** section
4. **Note what interface is selected** (probably shows "virbr0" or "Linux bridge")

**Option B: Check GNS3 Preferences:**

1. In GNS3: **Edit** → **Preferences**
2. Look for: **"Built-in"** or **"Builtin"** or **"NAT"** section
3. Check: **"default_nat_interface"** setting
4. **Note the current value**

---

### **Step 3: Fix NAT Configuration**

#### **Method 1: Reconfigure Existing NAT Cloud**

1. **Right-click** on NAT cloud → **"Configure"**
2. Find: **"Interfaces"** or **"Ethernet adapters"** section
3. **Remove** current interface (if any)
4. **Add** interface: **"VMware Network Adapter VMnet8"**
   - Look for it in the dropdown/list
   - It might be named: "VMnet8" or "VMware Network Adapter VMnet8"
5. Click **"OK"** or **"Apply"**
6. **Restart the NAT cloud:**
   - Right-click NAT → **"Stop"**
   - Wait 5 seconds
   - Right-click NAT → **"Start"**

#### **Method 2: Replace NAT with Cloud (If Method 1 doesn't work)**

1. **Delete** the current NAT cloud:
   - Right-click NAT → **"Delete"** (or select and press Delete key)
   
2. **Add a new Cloud:**
   - In left sidebar, find: **"Cloud"** (in "End devices" or "Cloud nodes" section)
   - **Drag Cloud** to canvas (where NAT was)
   
3. **Configure Cloud:**
   - Right-click Cloud → **"Configure"**
   - Go to: **"Ethernet adapters"** or **"Interfaces"** tab
   - Click: **"Add"** or **"+"** button
   - Select: **"VMware Network Adapter VMnet8"**
   - Click **"OK"**
   
4. **Reconnect Cloud to Switch:**
   - Click **"Add a link"** button (cable icon)
   - Click on **Cloud**
   - Click on **Switch**
   - Select appropriate ports

#### **Method 3: Fix in GNS3 Preferences (Global Setting)**

1. **Edit** → **Preferences**
2. Navigate to: **"Built-in"** or **"Builtin"** or **"NAT"**
3. Find: **"default_nat_interface"** or **"NAT interface"**
4. Change to: **"vmnet8"** or **"VMware Network Adapter VMnet8"**
5. Click **"OK"**
6. **Delete and re-add NAT cloud** in your topology
7. **Restart all nodes**

---

### **Step 4: Restart All Devices**

1. **Right-click on empty canvas** → **"Stop all nodes"**
2. Wait 10 seconds
3. **Right-click on empty canvas** → **"Start all nodes"**
4. Wait 2-3 minutes for everything to boot

---

### **Step 5: Verify IP Addresses**

**In Kali Linux console:**

1. Right-click Kali → **"Console"**
2. Login: `kali` / `kali`
3. Open Terminal
4. Run: `ip addr show eth0`
5. **Check IP address:**
   - ✅ **Valid:** `192.168.122.xxx` (Basic NAT - default)
   - ✅ **Valid:** `192.168.136.xxx` (VMware NAT - multiadapter)
   - ❌ **Problem:** If devices are on different ranges, they can't communicate!

**In Metasploitable console:**

1. Right-click Metasploitable → **"Console"**
2. Login: `msfadmin` / `msfadmin`
3. Run: `ifconfig eth0`
4. **Check IP address:**
   - ✅ **Valid:** `192.168.122.xxx` (Basic NAT)
   - ✅ **Valid:** `192.168.136.xxx` (VMware NAT)
   - ❌ **Problem:** Must match Kali's network range!

**Important:** Both devices must be on the **same network range** (both 192.168.122.x OR both 192.168.136.x)

---

### **Step 6: Test Connectivity**

**From Kali Terminal:**

```bash
# 1. Check your IP (note which network range)
ip addr show eth0

# 2. Find Metasploitable IP (if you don't know it)
# Look at Metasploitable console for its IP

# 3. Ping Metasploitable
ping [Metasploitable_IP]
# Example: ping 192.168.122.129 OR ping 192.168.136.129
# Should see replies! ✅

# 4. Ping gateway (use appropriate gateway for your network)
# If on 192.168.122.x:
ping 192.168.122.2
# OR if on 192.168.136.x:
ping 192.168.136.2
# Should work ✅

# 5. Ping internet
ping 8.8.8.8
# Should work ✅

# 6. Test DNS
ping google.com
# Should work ✅
```

**If all pings work: 🎉 Network is working!**

**Note:** Both network ranges work fine - the important thing is that all devices can communicate!

---

## 🔍 **Troubleshooting**

### **If devices are on different network ranges:**

**Problem:** Kali on 192.168.122.x, Metasploitable on 192.168.136.x (or vice versa)

**Solution:** Ensure all devices use the same NAT type:

1. **Option A: Use Basic NAT (192.168.122.x) - Easiest**
   - Default GNS3 NAT
   - Works out of the box
   - All devices should get 192.168.122.x IPs automatically

2. **Option B: Use VMware NAT (192.168.136.x)**
   - Configure NAT cloud to use vmnet8 (see Step 3 above)
   - All devices should get 192.168.136.x IPs

3. **Check VMware Network Adapter (if using vmnet8):**
   ```powershell
   # In PowerShell (run as Administrator)
   Get-NetAdapter | Where-Object { $_.Name -like "*VMnet8*" }
   ```
   - Should show VMnet8 adapter
   - If not found, VMware networking may need repair

4. **Try using Local Server instead of GNS3 VM:**
   - Edit → Preferences → Server
   - Check if "Local server" is available
   - Enable it and disable GNS3 VM
   - May simplify networking

5. **Manually set IPs (temporary workaround - ensure same range!):**
   ```bash
   # In Kali (example for 192.168.122.x)
   sudo ip addr add 192.168.122.100/24 dev eth0
   sudo ip route add default via 192.168.122.2
   
   # In Metasploitable (must be same range!)
   sudo ifconfig eth0 192.168.122.101 netmask 255.255.255.0
   sudo route add default gw 192.168.122.2
   ```

### **If NAT cloud configuration dialog doesn't show vmnet8:**

1. **Check VMware is installed correctly**
2. **Restart GNS3** (close and reopen)
3. **Check GNS3 can see VMware:**
   - Edit → Preferences → VMware
   - Should show VMware VMs list
   - If empty, VMware integration issue

---

## ✅ **Success Indicators**

After fixing, you should see:

- ✅ Kali IP: `192.168.122.xxx` OR `192.168.136.xxx` (both valid!)
- ✅ Metasploitable IP: **Same network range as Kali** (important!)
- ✅ Both can ping each other
- ✅ Both can ping `8.8.8.8`
- ✅ Both can resolve DNS (`ping google.com` works)

**Key point:** Both devices must be on the **same network range** to communicate!

---

## 🎯 **Next Steps After Network is Fixed**

1. **Save your project:** File → Save (Ctrl+S)
2. **Run first Nmap scan:**
   ```bash
   # From Kali
   nmap [Metasploitable_IP]
   ```
3. **Document your IPs:**
   - Write down Kali IP: `_____________`
   - Write down Metasploitable IP: `_____________`
   - Write down Gateway: `192.168.136.2`

4. **Continue with lab:**
   - Create OPNsense firewall VM
   - Build advanced topology
   - Deploy monitoring dashboard

---

## 📝 **Quick Reference**

**Basic NAT (Linux Bridge - virbr0):**
- Network: `192.168.122.0/24`
- Gateway: `192.168.122.1` or `192.168.122.2`
- DHCP Range: `192.168.122.128 - 192.168.122.254`
- Status: ✅ **Valid** - Default GNS3 NAT
- Use: Simple labs, local server

**VMware NAT Network (vmnet8):**
- Network: `192.168.136.0/24`
- Gateway: `192.168.136.2`
- DHCP Range: `192.168.136.128 - 192.168.136.254`
- DNS: Provided by VMware
- Status: ✅ **Valid** - VMware integration
- Use: Multiadapter setups, VMware integration

**Important:** Both are valid! Just ensure all devices use the same range.

---

**Created:** Current Session  
**Purpose:** Quick fix for network connectivity issue  
**Estimated time:** 5-10 minutes

