# 🚀 START HERE - Next Session Quick Start

**Last Session:** November 13, 2025  
**Current Progress:** 65% Complete  
**Status:** Lab partially functional, network needs fine-tuning

---

## ⚡ **QUICK RESUME (5 Minutes)**

### **Step 1: Launch GNS3** ⭐ **EASIEST WAY**

**Use the automated script (recommended):**
```powershell
# Navigate to scripts folder
cd C:\Users\<YourUsername>\Documents\gns3securitylab\scripts

# Run the start script (handles everything automatically!)
.\Start-GNS3.ps1
```

**Or double-click:** `Start-GNS3.bat` in the `scripts` folder

**What the script does automatically:**
- ✅ Checks if VMware is running (warns about conflicts)
- ✅ Removes any lock files
- ✅ Stops stuck processes
- ✅ Starts GNS3 cleanly

**Manual method (if you prefer):**
```powershell
# Make sure VMware is CLOSED first!
Get-Process vmplayer,vmware -ErrorAction SilentlyContinue
# Should return nothing

# Launch GNS3
Start-Process "C:\Program Files\GNS3\gns3.exe"
```

### **Step 2: Open Your Project**
1. Wait for GNS3 to fully load (30 seconds)
2. **File** → **Recent Projects** → Select your lab
3. Or: **File** → **Open Project** → Browse to your saved project

---

## 🎯 **WHERE YOU LEFT OFF**

### **✅ What's Working:**
- GNS3 installed (v2.2.49)
- Kali Linux imported
- Metasploitable imported  
- Basic topology created
- Devices connected

### **⏳ Network Configuration:**
**Understanding NAT networks:**
- **192.168.122.x** = Basic NAT (Linux bridge) - ✅ Valid!
- **192.168.136.x** = VMware NAT (vmnet8) - ✅ Valid!
- **Important:** All devices must be on the **same network range**
- If devices are on different ranges, they can't communicate

---

## 🔧 **NETWORK CONFIGURATION**

### **Understanding Your NAT Setup**

**GNS3 NAT can use two different network ranges:**

| Network Range | NAT Type | Interface | When to Use |
|--------------|----------|-----------|-------------|
| **192.168.122.0/24** | Basic NAT | Linux bridge (virbr0) | Default, simple labs, local server |
| **192.168.136.0/24** | VMware NAT | VMware vmnet8 | VMware integration, multiadapter |

**Both are valid!** The important thing is:
- ✅ All devices must be on the **same network range**
- ✅ Gateway must be reachable
- ✅ Internet access must work

### **If Devices Are on Different Networks:**

**Problem:** Kali on 192.168.122.x, Metasploitable on 192.168.136.x → Can't communicate!

**Solution:** Ensure all devices use the same NAT type:

**Option A: Use Basic NAT (192.168.122.x)**
- Default GNS3 NAT
- Works out of the box
- All devices get 192.168.122.x IPs

**Option B: Use VMware NAT (192.168.136.x)**
1. Delete NAT cloud
2. Add **Cloud** (from Cloud nodes section)
3. Right-click → Configure
4. Choose: **"VMware Network Adapter VMnet8"**
5. Connect to switch
6. Restart all nodes
7. All devices get 192.168.136.x IPs

**Option C: Configure GNS3 Preferences**
1. Edit → Preferences
2. Built-in (or Builtin)
3. Set "default_nat_interface" = **"vmnet8"** (for 192.168.136.x)
4. Or leave default (for 192.168.122.x)
5. Click OK
6. Restart GNS3

---

## 📋 **Testing Checklist**

**Once network is fixed:**

```bash
# In VPCS
ip dhcp
show ip
# Should show: 192.168.122.xxx OR 192.168.136.xxx (both valid!)

# Test connectivity (use appropriate gateway for your network)
ping 192.168.122.2      # Gateway for basic NAT
# OR
ping 192.168.136.2      # Gateway for VMware NAT
ping 8.8.8.8            # Internet
ping [Kali_IP]          # If Kali is started
```

**In Kali:**
```bash
ip addr show eth0       # Check IP (note which network range)
ip route                # Check gateway  
ping [VPCS_IP]          # Test to VPCS
ping [Metasploitable]   # Test to Meta
ping 8.8.8.8            # Test internet
```

**Important:** All devices should be on the **same network range** (all 192.168.122.x OR all 192.168.136.x)

**Success = All pings work!** ✅

---

## 📚 **Key Files to Reference**

- **`SESSION_PROGRESS_NOVEMBER_13_2025.md`** - Complete session summary
- **`NETWORK_TROUBLESHOOTING.md`** - Network issue solutions
- **`FIRST_TOPOLOGY_GUIDE.md`** - Topology building steps
- **`COMMON_ISSUES_AND_SOLUTIONS.md`** - All troubleshooting

---

## 🎯 **Session Goals**

**Primary goal:**
- ✅ Get all devices on same network (192.168.136.x)
- ✅ Verify full connectivity
- ✅ Test internet access

**Secondary goals:**
- ✅ Run first Nmap scan
- ✅ Test attack from Kali to Metasploitable
- ✅ Document working IP scheme

**Stretch goals:**
- ⏳ Begin OPNsense VM creation
- ⏳ Plan advanced topology

---

## ⚠️ **Important Reminders**

**Before starting:**
- ✅ **Use the Start-GNS3.ps1 script** - It handles everything automatically!
- ✅ Close VMware before opening GNS3 (or let the script handle it)
- ✅ GNS3 versions are matched (2.2.49)
- ✅ Don't update anything (it's working now)

**When finished:**
- ✅ **Use the Stop-GNS3.ps1 script** - Safely closes GNS3 and releases locks
- ✅ Or manually: Stop all nodes, then close GNS3

**During work:**
- ✅ Save project frequently (Ctrl+S)
- ✅ Document IP addresses as assigned
- ✅ Take notes on what works

---

## 💡 **Quick Wins**

**If stuck on network issue:**
1. Try using **local server** instead of GNS3 VM
2. Simpler networking
3. Avoids vmnet complexity
4. May resolve issues immediately

---

## 🎊 **You're Doing Great!**

**Progress so far:**
- ✅ 65% lab complete
- ✅ Major obstacles overcome
- ✅ Excellent documentation created
- ✅ Foundation is solid

**Next session will focus on:**
- Getting network fully functional
- First successful attack tests
- Moving toward complete lab

---

**See you next session!** 🚀

**Quick start:** Launch GNS3 → Open project → Fix network → Test!

---

**Created:** November 13, 2025  
**Purpose:** Quick resume guide  
**Estimated next session:** 2-3 hours to network + testing


