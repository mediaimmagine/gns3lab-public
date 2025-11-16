# GNS3 First Launch Setup Guide

**Date:** November 13, 2025  
**Purpose:** Guide you through GNS3's initial configuration

---

## 🚀 GNS3 IS NOW LAUNCHING!

On first launch, GNS3 will present you with a **Setup Wizard**. Follow this guide to configure it correctly for your security lab.

---

## 📋 SETUP WIZARD - STEP BY STEP

### Step 1: Welcome Screen
**What you'll see:**
- Welcome to GNS3 setup wizard
- Information about first-time configuration

**What to do:**
- ✅ Click **"Next"** to continue

---

### Step 2: Server Configuration
**What you'll see:**
- Options for running GNS3 server:
  - **Run appliances in a virtual machine (recommended)**
  - Run appliances on my local computer
  - Run appliances on a remote server

**What to choose:**
- ✅ Select: **"Run appliances in a virtual machine (recommended)"**

**Why?**
- Better isolation and performance
- Can run multiple VMs simultaneously
- Doesn't strain your Windows host
- Industry standard approach

**Then click:** "Next"

---

### Step 3: GNS3 VM Selection
**What you'll see:**
- Virtualization software options:
  - VMware Workstation / Player
  - VirtualBox
  - Hyper-V

**What to choose:**
- ✅ Select: **"VMware Workstation / Player"**

**Why?**
- You already have VMware 17.5.2 installed
- Best performance and compatibility
- Already have a GNS3 VM configured

**⚠️ CRITICAL VERSION WARNING:**
**GNS3 application and GNS3 VM MUST be the same version!**
- If GNS3 is 2.2.54, VM must be 2.2.54
- If versions don't match, you'll get errors
- **Check version BEFORE proceeding!**

**Alternative:** Use local server (no VM needed) - see below

**Then click:** "Next"

---

### Step 4: GNS3 VM Path Configuration
**What you'll see:**
- Options:
  - Download the GNS3 VM
  - Use an existing GNS3 VM

**OPTION A: Use Your Existing GNS3 VM (Recommended - Faster!)**

**What to choose:**
- ✅ Select: **"Use an existing GNS3 VM"**
- ✅ Browse to: `C:\Users\<YourUsername>\Documents\Virtual Machines\GNS3 GENERICA`
- ✅ Select the `.vmx` file in that directory

**Advantages:**
- ⚡ Immediate - no download needed
- Already configured from previous work
- Saves ~500 MB download

**OPTION B: Download Fresh GNS3 VM (If existing VM has issues)**

**What to choose:**
- ✅ Select: **"Download the GNS3 VM"**
- Choose download location (recommend: `C:\Users\<YourUsername>\Downloads\`)
- Wait for download (~500 MB, 5-10 minutes)
- GNS3 will automatically import it to VMware

**Then click:** "Next"

---

### Step 5: GNS3 VM Resource Allocation
**What you'll see:**
- RAM allocation slider
- CPU core allocation slider

**Recommended Settings for Your System (64 GB RAM, 16 cores):**

**Conservative (Start with this):**
```
RAM:  4 GB (4096 MB)
CPUs: 4 cores
```

**Aggressive (If you need more power later):**
```
RAM:  8 GB (8192 MB)
CPUs: 4 cores
```

**What to choose:**
- ✅ RAM: **4 GB** (4096 MB) - start conservative
- ✅ CPUs: **4 cores**

**Why these settings?**
- Leaves plenty of resources for other VMs
- 4 GB is sufficient for most labs
- You can increase later if needed
- Keeps system responsive

**Then click:** "Next"

---

### Step 6: Local Server Configuration
**What you'll see:**
- Option to enable local server
- Port configuration (default: 3080)

**What to choose:**
- ✅ **Enable local server**: YES (keep it checked)
- ✅ **Port**: 3080 (default is fine)
- ✅ **Host binding**: 127.0.0.1 (localhost - default)

**Why enable local server?**
- Allows running some appliances locally
- Better for lightweight devices
- Gives you flexibility
- **Avoids version matching issues!** (no VM needed)

**💡 For This Security Lab:**
**You can use ONLY local server** - no GNS3 VM needed!
- Your VMs (Kali, Metasploitable) use VMware directly
- Switches/routers work fine on local server
- Simpler setup, no version matching required

**Then click:** "Next"

---

### Step 7: Project Location
**What you'll see:**
- Default project location: `%USERPROFILE%\GNS3\projects`

**What to choose:**
- ✅ **Keep default location** (recommended)
- OR change to: `C:\Users\<YourUsername>\Documents\gns3securitylab\projects`

**Recommendation:**
- Keep the default for now
- Easier to find and manage
- Standard location

**Then click:** "Next"

---

### Step 8: Summary & Finish
**What you'll see:**
- Summary of your configuration choices
- Review all settings

**What to do:**
- ✅ Review all settings
- ✅ Click **"Finish"**

**GNS3 will now:**
1. Save your configuration
2. Start the GNS3 VM in VMware
3. Connect to the GNS3 VM
4. Open the main GNS3 interface

**This may take 1-2 minutes** - be patient! ⏳

---

## 🎉 AFTER SETUP WIZARD COMPLETES

### You'll See:
- GNS3 main window opens
- Blank canvas (project area) in the center
- Device list on the left sidebar
- Console/logs at the bottom
- Toolbar at the top

### First Things to Check:

#### 1. Verify GNS3 VM is Running
**Check VMware:**
```powershell
# Run this command to verify
Get-Process | Where-Object { $_.ProcessName -eq "vmware" }
```

**Or:** Open VMware Workstation and verify "GNS3 VM" is running

#### 2. Check Server Status
**In GNS3:**
- Look at bottom right corner
- You should see: **Green circle** with "GNS3 VM: Connected"
- If red: GNS3 VM isn't running properly

#### 3. Verify Connectivity
**In GNS3 menu:**
- Click: **Edit → Preferences**
- Navigate to: **Server → GNS3 VM**
- Check: Status should show **"Running"**

---

## 🔧 IMMEDIATE POST-SETUP TASKS

### 1. Create Your First Project
```
1. File → New Blank Project
2. Name: "Security Lab Test"
3. Location: (default is fine)
4. Click: OK
```

### 2. Familiarize Yourself with Interface
**Left Sidebar:**
- Browse routers (Cisco, etc.)
- Browse switches
- Browse end devices
- Browse security devices

**Main Canvas:**
- This is where you'll build your topology
- Drag and drop devices here
- Connect devices with links

**Bottom Panel:**
- Console access to devices
- Server logs
- Topology summary

### 3. Test Basic Functionality
**Add a simple device:**
```
1. Left sidebar → End devices
2. Find "VPCS" (Virtual PC Simulator)
3. Drag it to the canvas
4. Right-click → Start
5. Right-click → Console

If console opens: ✅ GNS3 is working!
```

---

## 🎯 NEXT STEPS AFTER SUCCESSFUL LAUNCH

Once GNS3 is running and you've verified it works:

### Step 1: Import Kali Linux ✅
**File ready:** `C:\Users\<YourUsername>\Downloads\GNS3_Lab_VMs\Kali_Linux\kali-linux-2025.3-vmware-amd64.vmx`

**Process:**
```
1. In VMware: File → Open
2. Browse to the Kali .vmx file
3. Open it
4. Power it on to verify it works
5. Shut it down
6. In GNS3: Edit → Preferences → VMware → VMware VMs
7. Click "New"
8. Select the Kali VM from list
9. Configure network adapters (allow custom adapters)
10. Click OK
```

### Step 2: Import Metasploitable 2 ✅
**File ready:** `C:\Users\<YourUsername>\Downloads\GNS3_Lab_VMs\Metasploitable2\Metasploitable.vmx`

**Same process as Kali:**
- Open in VMware first
- Test boot
- Import to GNS3

### Step 3: Create OPNsense VM 🔧
**ISO ready:** `C:\Users\<YourUsername>\Downloads\GNS3_Lab_VMs\OPNsense-25.7-dvd-amd64.iso`

**Process:**
```
1. In VMware: Create New Virtual Machine
2. Select "Custom"
3. Choose: FreeBSD 64-bit
4. Disk: 20 GB
5. RAM: 2-4 GB
6. CPUs: 2 cores
7. Network: 3 adapters (for multi-interface firewall)
8. Attach ISO to CD/DVD drive
9. Install OPNsense (guided installer)
10. Import to GNS3 after installation
```

### Step 4: Create Ubuntu Server VM 🔧
**ISO ready:** `C:\Users\<YourUsername>\Downloads\GNS3_Lab_VMs\ubuntu-22.04.5-live-server-amd64.iso`

**Process:**
```
1. In VMware: Create New Virtual Machine
2. Select Ubuntu 64-bit
3. Disk: 20-25 GB
4. RAM: 2-4 GB
5. CPUs: 2 cores
6. Network: 1 adapter
7. Attach ISO to CD/DVD drive
8. Install Ubuntu Server
   - Choose: "Ubuntu Server (minimized)"
   - Install OpenSSH server
9. Import to GNS3 after installation
```

### Step 5: Build the Network Topology
**Follow:** `docs\QUICKSTART_ATTACK_LAB.md`

**Basic topology:**
```
[Internet Cloud]
      |
[OPNsense Firewall] (3 interfaces)
      |
      +--- [Management: 192.168.50.x]
      |         |
      |    [Ubuntu Log Server]
      |
      +--- [Attack Network: 192.168.1.x]
      |         |
      |    [Kali Linux]
      |
      +--- [Victim Network: 192.168.2.x]
                |
           [Metasploitable 2]
```

---

## ⚠️ COMMON FIRST-LAUNCH ISSUES

### Issue 1: "GNS3 VM Appears in Use" 🔥 VERY COMMON!
**Symptoms:** Error when starting GNS3: "The VM appears in use"

**Cause:** VMware Workstation/Player is open

**Solutions:**
```
1. Close VMware completely
2. Close GNS3 if open
3. Wait 5 seconds
4. Open ONLY GNS3 (not VMware)
5. GNS3 will control the VM
```

**The Golden Rule:**
⚠️ **NEVER have both VMware AND GNS3 open at the same time!**
(When using GNS3 VM)

**Better solution:** Use local server - no VM conflicts!

### Issue 2: GNS3 VM Won't Start
**Symptoms:** Red circle in bottom right, "Connection failed"

**Solutions:**
```
1. Check VMware is CLOSED (not running)
2. Restart GNS3
3. Wait 30-60 seconds for VM to start
4. Check GNS3 VM has network (VMnet interfaces)
5. Verify firewall isn't blocking port 3080
```

### Issue 2: Can't Find Existing GNS3 VM
**Solutions:**
```
1. Browse manually to VM directory
2. Look for .vmx file
3. If VM is corrupted, download fresh one
4. Check VM isn't already running in VMware
```

### Issue 3: Not Enough Resources Warning
**Solutions:**
```
1. Reduce GNS3 VM RAM to 2 GB temporarily
2. Close other VMware VMs
3. Reduce CPU cores to 2
4. You can increase later when needed
```

### Issue 4: Network Connection Problems
**Solutions:**
```
1. Verify VMware virtual adapters exist:
   - VMnet1 (Host-only)
   - VMnet8 (NAT)
2. In VMware: Edit → Virtual Network Editor
3. Restore defaults if needed
4. Restart VMware services
```

---

## 🔍 VERIFICATION CHECKLIST

After setup completes, verify these:

- [ ] GNS3 window is open
- [ ] Bottom right shows green "GNS3 VM: Connected"
- [ ] VMware shows "GNS3 VM" running
- [ ] Can create a new project
- [ ] Can see devices in left sidebar
- [ ] Can drag VPCS to canvas
- [ ] Can start VPCS device
- [ ] Can open console to VPCS
- [ ] No error messages in console panel

**If all checked: ✅ GNS3 is properly configured!**

---

## 📚 USEFUL KEYBOARD SHORTCUTS

Once GNS3 is running:

```
Ctrl + N     = New project
Ctrl + O     = Open project
Ctrl + S     = Save project
Ctrl + A     = Select all devices
Delete       = Delete selected device
Ctrl + D     = Duplicate device
Space        = Add a note
Ctrl + R     = Start all devices
Ctrl + Shift+R = Stop all devices
F12          = Screenshot
```

---

## 🎓 QUICK TIPS FOR BEGINNERS

### Tip 1: Start Small
- Don't build the full lab on day 1
- Start with 2-3 devices
- Test connectivity first
- Add complexity gradually

### Tip 2: Save Often
- GNS3 projects can be large
- Save after each major change
- Keep backups of working configs

### Tip 3: Resource Management
- Don't start all VMs at once
- Start only what you're actively using
- Monitor your RAM usage
- Shut down idle VMs

### Tip 4: Use Snapshots
- In VMware, take snapshots before major changes
- Especially important for vulnerable VMs
- Easy to reset to clean state

### Tip 5: Document Everything
- Take notes on IP addresses
- Document network configs
- Screenshot your topology
- Keep a lab journal

---

## 🚀 READY TO BUILD!

Once the setup wizard completes successfully:

1. ✅ Take a moment to explore the interface
2. ✅ Create a test project
3. ✅ Try adding a simple device (VPCS)
4. ✅ Verify everything works
5. ✅ Then start importing your VMs!

---

## 📞 NEED HELP?

If you encounter issues:

1. **Check GNS3 logs:**
   - View → Docks → Console
   - Look for error messages

2. **Check GNS3 VM status:**
   - Edit → Preferences → GNS3 VM
   - Verify status is "Running"

3. **Restart components:**
   ```powershell
   # Restart GNS3 VM
   # In VMware: Right-click GNS3 VM → Power → Restart Guest
   
   # Or restart GNS3 entirely
   # Close GNS3, restart it
   ```

4. **Check VMware services:**
   ```powershell
   Get-Service | Where-Object {$_.Name -like "*vmware*"} | Restart-Service
   ```

---

## 🎉 SUCCESS INDICATORS

**You'll know setup succeeded when:**

✅ GNS3 window opens without errors  
✅ Green circle shows "GNS3 VM: Connected"  
✅ Can create and open projects  
✅ Can drag devices to canvas  
✅ Can start devices and access console  
✅ No red error indicators anywhere  

**When you see these: CONGRATULATIONS! GNS3 is ready!** 🎊

---

## 📖 NEXT READING

After successful setup, read these next:

1. `docs\QUICKSTART_ATTACK_LAB.md` - Build your first lab
2. `docs\GNS3_LAB_SETUP_CHECKLIST.md` - Detailed setup steps
3. `docs\SIMPLE_ATTACK_LAB_GUIDE.md` - Simplified instructions

---

**Generated:** November 13, 2025  
**Purpose:** First-time GNS3 configuration guide  
**Status:** Ready to use

*Good luck with your setup! You're about to build something awesome!* 🚀

