# VM Import Guide - Step by Step

**Date:** November 13, 2025  
**Purpose:** Import downloaded VMs into GNS3 for the Security Lab

---

## 🎯 **OVERVIEW**

You have **4 VMs** to import. We'll do them in this order:

1. ✅ **Kali Linux** (Priority: HIGH) - Attack platform
2. ✅ **Metasploitable 2** (Priority: HIGH) - Vulnerable target
3. 🔧 **OPNsense** (Priority: MEDIUM) - Firewall (needs installation first)
4. 🔧 **Ubuntu Server** (Priority: MEDIUM) - Log server (needs installation first)

**Today's goal:** Import Kali Linux and Metasploitable 2

---

## ⚠️ **CRITICAL: VM LOCATION REQUIREMENT**

**GNS3 and VMware ONLY scan VMs in the standard Virtual Machines directory!**

### **Required Location:**
```
C:\Users\<YourUsername>\Documents\Virtual Machines\
```

### **Common Mistake:**
- ❌ Downloading to: `Downloads\` folder
- ❌ Extracting to: Desktop, Downloads, or other locations
- ❌ Leaving VMs in temporary folders

### **Why This Matters:**
- GNS3 reads VMware's inventory file
- VMware only tracks VMs in standard locations
- VMs in Downloads **won't appear** in GNS3's dropdown!

### **Solution:**
**ALWAYS** place VM folders in:
```
C:\Users\<YourUsername>\Documents\Virtual Machines\[VM_Name]\
```

**Example correct structure:**
```
C:\Users\<YourUsername>\Documents\Virtual Machines\
├── Kali-Linux-2025\
│   └── kali-linux.vmx
├── Metasploitable2\
│   └── Metasploitable.vmx
├── OPNsense\
│   └── OPNsense.vmx
└── Ubuntu-LogServer\
    └── Ubuntu.vmx
```

---

## 📋 **STEP 1: IMPORT KALI LINUX**

### Why Start with Kali?
- It's your primary attack platform
- Pre-configured and ready to use
- Essential for penetration testing
- Has VMX file (ready to import)

### Phase A: Test Kali in VMware First (5 minutes)

**Purpose:** Verify the VM works before importing to GNS3

```powershell
# 1. Launch VMware Workstation
Start-Process "vmware"

# Wait for VMware to open, then continue manually:
```

**In VMware GUI:**
1. Click: **File** → **Open**
2. Navigate to: `C:\Users\<YourUsername>\Downloads\GNS3_Lab_VMs\Kali_Linux\`
3. Find file: `kali-linux-2025.3-vmware-amd64.vmx`
4. Click: **Open**

**You'll see a dialog:**
- Question: "Did you move this VM or copy it?"
- Answer: Click **"I Copied It"**
- This generates new MAC addresses

**Test Boot:**
5. In VMware library: Select "kali-linux-2025.3-vmware-amd64"
6. Click: **▶ Play virtual machine**
7. Wait 1-2 minutes for boot

**Login Screen Appears:**
- Username: `kali`
- Password: `kali`

**Verify it works:**
8. Desktop should load
9. Try opening Terminal (click terminal icon in top bar)
10. Type: `whoami` (should show "kali")
11. Type: `ifconfig` (should show network interfaces)

**Success indicator:** 
- ✅ Desktop loads properly
- ✅ Terminal works
- ✅ No error messages

**Shut Down:**
12. Click power icon (top right)
13. Select: **Power Off**
14. Wait for VM to fully shut down
15. **Close VMware** (important - so GNS3 can control it)

---

### Phase B: Import Kali to GNS3 (10 minutes)

**Purpose:** Make Kali available in your GNS3 projects

**In GNS3 Window:**

#### Step 1: Open Preferences
1. Click menu: **Edit** → **Preferences**
2. In left sidebar: Look for **VMware** section
3. Click to expand: **VMware**
4. Click on: **VMware VMs**

#### Step 2: Add New VM
5. Click button: **New** (usually bottom of the window)

**Wizard appears: "New VMware VM"**

#### Step 3: VMware VM Selection
6. Dialog shows: "Run this VMware VM on..."
7. Select option: **"Run this VMware VM on my local computer"**
8. Click: **Next**

#### Step 4: Select Kali from List
9. You'll see dropdown: "VMware VM"
10. Click dropdown and look for: **"kali-linux-2025.3-vmware-amd64"**
11. Select it
12. Click: **Finish**

#### Step 5: Configure Network Adapters (IMPORTANT!)
13. Back in VMware VMs list, find: "kali-linux-2025.3-vmware-amd64"
14. Click on it to select it
15. Click button: **Edit**

**In Edit window:**
16. Find the network adapter checkbox (see note below)
17. ✅ **CHECK THIS BOX** (very important!)
18. Click: **OK**

**⚠️ Note on wording:** The checkbox may say:
- "Allow GNS3 to use any configured VMware adapter"
- **OR** "Allow GNS3 to override any custom adapter"
- **Both are the same option!** Check whichever one you see.

#### Step 6: Close Preferences
19. Click: **OK** to close Preferences window

**Success!** Kali Linux is now in GNS3!

---

### Phase C: Test Kali in GNS3 (5 minutes)

**Purpose:** Verify GNS3 can control Kali properly

#### Create Test Project
1. In GNS3: **File** → **New Blank Project**
2. Name: `Kali Test`
3. Location: (default is fine)
4. Click: **OK**

#### Add Kali to Canvas
5. Look at **left sidebar**
6. Find section: **End devices** (may need to scroll)
7. Find icon: **kali-linux-2025.3-vmware-amd64**
8. **Drag** the icon onto the **canvas** (center area)
9. Icon appears on canvas

#### Start Kali
10. **Right-click** on Kali icon
11. Select: **Start**
12. Wait 1-2 minutes (icon will show play symbol when ready)

#### Open Console
13. **Right-click** on Kali icon again
14. Select: **Console**
15. VMware console window opens
16. Login: kali / kali
17. Desktop loads

**Success indicators:**
- ✅ Kali starts from GNS3
- ✅ Console opens
- ✅ Can login
- ✅ Desktop works

#### Stop Kali
18. **Right-click** on Kali icon
19. Select: **Stop**
20. Wait for it to shut down

**Close test project:**
21. File → Close Project (don't need to save)

---

## 📋 **STEP 2: IMPORT METASPLOITABLE 2**

### Why Metasploitable?
- Intentionally vulnerable target
- Perfect for testing attacks
- Pre-configured with exploitable services
- Quick to import (same process as Kali)

### Phase A: Test in VMware (5 minutes)

**In VMware:**
1. File → Open
2. Navigate to: `C:\Users\<YourUsername>\Downloads\GNS3_Lab_VMs\Metasploitable2\`
3. Open: `Metasploitable.vmx`
4. If asked: Click **"I Copied It"**
5. **▶ Play virtual machine**

**Login Screen:**
- Username: `msfadmin`
- Password: `msfadmin`

**You'll see:**
- Text-based login (no GUI)
- Command prompt after login

**Verify:**
6. Login successfully
7. Try command: `ip addr` or `ifconfig`
8. Should see network interfaces

**Shut down:**
9. Type: `sudo poweroff`
10. Enter password: `msfadmin`
11. VM shuts down

**Close VMware** again

---

### Phase B: Import to GNS3 (5 minutes)

**Same process as Kali:**

1. In GNS3: **Edit** → **Preferences**
2. **VMware** → **VMware VMs**
3. Click: **New**
4. Select: **"Run this VMware VM on my local computer"**
5. Click: **Next**
6. From dropdown, select: **"Metasploitable"**
7. Click: **Finish**
8. Click on "Metasploitable" in list
9. Click: **Edit**
10. ✅ Check the adapter option (wording may vary - see note below)
11. Click: **OK**
12. Click: **OK** to close Preferences

**⚠️ Adapter option wording:** May say "use any configured VMware adapter" OR "override any custom adapter" - same thing!

**Success!** Metasploitable is now in GNS3!

---

### Phase C: Test in GNS3 (5 minutes)

1. Create new test project: `Metasploitable Test`
2. Find **Metasploitable** icon in left sidebar
3. Drag to canvas
4. Right-click → **Start**
5. Right-click → **Console**
6. Login: msfadmin / msfadmin
7. Verify it works
8. Right-click → **Stop**

---

## 📋 **STEP 3: CREATE BASIC TEST TOPOLOGY**

### Purpose
Test that both VMs can communicate with each other

### Simple Network Setup (10 minutes)

#### Create New Project
1. **File** → **New Blank Project**
2. Name: `Security Lab - Basic Test`
3. Click: **OK**

#### Add Network Components

**From left sidebar, add:**

1. **NAT Cloud** (for internet access)
   - Find in: **End devices** section
   - Icon: Cloud with "NAT"
   - Drag to **top** of canvas

2. **Switch**
   - Find in: **Switches** section
   - Icon: Network switch
   - Drag to **center** of canvas

3. **Kali Linux**
   - Find in: **End devices**
   - Drag to **left** of switch

4. **Metasploitable**
   - Find in: **End devices**
   - Drag to **right** of switch

#### Connect Devices

**To connect (create links):**

5. Click **Add a link** button (cable icon in toolbar)
6. Click on **NAT Cloud**
7. Click on **Switch**
   - Choose NAT adapter
   - Choose any switch port
8. Click on **Kali**
9. Click on **Switch**
   - Choose Kali's network adapter (eth0)
   - Choose any switch port
10. Click on **Metasploitable**
11. Click on **Switch**
    - Choose eth0
    - Choose any switch port

**Your topology should look like:**
```
        [NAT Cloud]
             |
        [Switch]
         /     \
    [Kali]   [Metasploitable]
```

#### Start All Devices

12. **Right-click on canvas** (empty space)
13. Select: **Start all nodes**
14. Wait 2-3 minutes for everything to boot

#### Test Connectivity

**In Kali console:**
15. Right-click Kali → Console
16. Login: kali / kali
17. Open Terminal
18. Check IP: `ip addr show eth0`
19. Note your IP (probably 192.168.x.x)

**In Metasploitable console:**
20. Right-click Metasploitable → Console
21. Login: msfadmin / msfadmin
22. Check IP: `ip addr` or `ifconfig`
23. Note the IP address

**Test ping:**
24. From Kali Terminal: `ping [Metasploitable_IP]`
   - Example: `ping 192.168.136.129`
25. You should see replies!

**Success indicators:**
- ✅ Both VMs get IP addresses
- ✅ Ping works between them
- ✅ Both can access internet (try: `ping 8.8.8.8`)

#### Test Internet Access

**In Kali:**
26. `ping 8.8.8.8` (Google DNS)
27. `curl ifconfig.me` (shows your external IP)

**If these work:** ✅ Network is configured correctly!

#### Save Your Project

28. **File** → **Save**
29. Your topology is saved

#### Stop All

30. Right-click canvas → **Stop all nodes**

---

## 🎉 **SUCCESS CRITERIA**

After completing these steps, you should have:

- ✅ Kali Linux imported and working in GNS3
- ✅ Metasploitable 2 imported and working in GNS3
- ✅ Basic topology created
- ✅ Network connectivity verified
- ✅ Both VMs can talk to each other
- ✅ Internet access working

---

## ⚠️ **TROUBLESHOOTING**

### Issue 1: VM Won't Show in GNS3 List

**Problem:** Can't find VM in dropdown when importing

**Solutions:**
```
1. Make sure VMware is closed (GNS3 needs full control)
2. Restart GNS3
3. In VMware: File → Open → Browse to .vmx file manually
4. Try importing again
5. Check VM isn't running in VMware
```

### Issue 2: "VM is Already in Use" Error

**Problem:** GNS3 says VM is busy

**Solutions:**
```
1. Close VMware completely
2. In GNS3: Edit → Preferences → VMware VMs
3. Remove the VM and re-add it
4. Restart GNS3 if needed
```

### Issue 3: No Network Connectivity

**Problem:** VMs can't ping each other

**Solutions:**
```
1. Verify links are connected (green lines)
2. Check both VMs are started (play icon visible)
3. In VM: Check IP address is assigned
   - Run: ip addr or ifconfig
4. Try restarting the switch
5. Check firewall isn't blocking (unlikely in Kali/Metasploitable)
6. Verify "Allow any configured adapter" was checked
```

### Issue 4: Console Won't Open

**Problem:** Right-click → Console does nothing

**Solutions:**
```
1. Make sure VM is started first
2. Wait 30 seconds after starting
3. Check VMware is installed properly
4. Try: Right-click → Auxiliary console
5. Manually open VMware and select the VM
```

### Issue 5: Very Slow Performance

**Problem:** VMs are sluggish

**Solutions:**
```
1. Check VM resource allocation in VMware
2. Don't run too many VMs simultaneously
3. Close other applications
4. Allocate more RAM to VMs if needed
5. Check disk space isn't full
```

---

## 📊 **Progress Checklist**

After completing this guide:

```
KALI LINUX
☐ Tested in VMware standalone
☐ Imported to GNS3
☐ Network adapters configured
☐ Tested in GNS3 project
☐ Console works
☐ Can login

METASPLOITABLE 2
☐ Tested in VMware standalone
☐ Imported to GNS3
☐ Network adapters configured
☐ Tested in GNS3 project
☐ Console works
☐ Can login

BASIC TOPOLOGY
☐ Project created
☐ NAT cloud added
☐ Switch added
☐ Kali added
☐ Metasploitable added
☐ All devices connected
☐ All devices started
☐ IP addresses assigned
☐ Ping test successful
☐ Internet access verified
☐ Project saved
```

---

## 🚀 **AFTER THIS GUIDE**

Once you've successfully completed these steps:

### Next Immediate Steps:
1. **Create OPNsense Firewall VM** (needs installation)
2. **Create Ubuntu Log Server VM** (needs installation)
3. **Import both to GNS3**
4. **Build complete lab topology**

### Full Lab Topology:
```
                [NAT/Internet]
                      |
                [OPNsense FW]
              (3 interfaces)
                      |
         +------------+------------+
         |            |            |
    [Mgmt Net]   [Attack]    [Victim]
   192.168.50.x  192.168.1.x  192.168.2.x
         |            |            |
  [Ubuntu Log]   [Kali]    [Metasploitable]
```

---

## 💡 **TIPS FOR SUCCESS**

### Tip 1: One at a Time
- Import one VM at a time
- Test each before moving to next
- Don't rush the process

### Tip 2: Always Close VMware
- GNS3 needs exclusive control of VMs
- Close VMware before using GNS3
- Can reopen VMware when done with GNS3

### Tip 3: Save Your Work
- Save GNS3 projects frequently
- Take snapshots in VMware before major changes
- Document IP addresses as you assign them

### Tip 4: Resource Management
- Don't start all VMs at once initially
- Start only what you're actively using
- Monitor RAM usage (Task Manager)

### Tip 5: Keep Notes
- Write down IP addresses
- Document any issues and solutions
- Keep a lab journal

---

## 📚 **NEXT READING**

After completing VM imports:

1. `docs\QUICKSTART_ATTACK_LAB.md` - Build full lab
2. `docs\GNS3_LAB_SETUP_CHECKLIST.md` - Detailed setup
3. Continue with OPNsense and Ubuntu installation

---

## ⏱️ **TIME ESTIMATES**

| Task | Time Required |
|------|---------------|
| Import Kali Linux | 20 minutes |
| Import Metasploitable | 15 minutes |
| Create basic topology | 15 minutes |
| Test connectivity | 10 minutes |
| **TOTAL** | **~60 minutes** |

---

## 🎯 **YOUR GOAL FOR TODAY**

**Minimum Goal:**
- ✅ Import Kali Linux to GNS3
- ✅ Import Metasploitable to GNS3
- ✅ Create basic test topology
- ✅ Verify network connectivity

**Stretch Goal:**
- ✅ Start creating OPNsense VM
- ✅ Start creating Ubuntu VM

**You can do this!** Take it step by step. 🚀

---

**Created:** November 13, 2025  
**Status:** Ready to use  
**Estimated Time:** ~1 hour  
**Difficulty:** ⭐⭐ Intermediate

*Follow these steps carefully and you'll have a working lab in no time!*

