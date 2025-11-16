# GNS3 Version Management Guide

**Purpose:** Understand and manage GNS3 version compatibility

---

## 🎯 **The Golden Rule**

**GNS3 Application and GNS3 VM MUST be the EXACT same version!**

```
GNS3 GUI:  2.2.54
GNS3 VM:   2.2.54  ← MUST MATCH!
           ↑   ↑
        MAJOR.MINOR.PATCH
        ALL must match!
```

---

## ⚠️ **What Happens with Version Mismatch**

### **Error Messages You'll See:**
```
Error while creating node from template
GNS3 version 2.2.54 is not the same as the GNS3 VM version 2.2.49
Please upgrade the GNS3 VM
```

### **Problems:**
- ❌ Cannot add switches
- ❌ Cannot add routers
- ❌ Cannot create topology
- ❌ Devices fail to start
- ❌ Lab completely unusable

---

## 🔍 **How to Check Versions**

### **Check GNS3 Application Version:**

**Method 1: In GNS3**
```
1. Open GNS3
2. Help → About
3. Look for version number (e.g., "2.2.54")
```

**Method 2: Command Line**
```powershell
& "C:\Program Files\GNS3\gns3.exe" --version
```

### **Check GNS3 VM Version:**

**Method 1: In GNS3**
```
1. Open GNS3
2. Help → About
3. Scroll down to see "GNS3 VM" version
```

**Method 2: Look at Bottom Right**
```
In GNS3 main window, bottom right corner shows:
"GNS3 VM: 2.2.49" (example)
```

**Method 3: In VM Console**
```
1. Start GNS3 VM in VMware
2. Open console
3. Version shown in menu/banner
```

---

## ✅ **Solutions for Version Mismatch**

### **Solution 1: Use Local Server (Recommended for This Lab)**

**Skip the GNS3 VM entirely!**

**For this security lab, you DON'T need the GNS3 VM:**
- ✅ Kali Linux → VMware VM
- ✅ Metasploitable → VMware VM
- ✅ OPNsense → VMware VM
- ✅ Ubuntu Server → VMware VM
- ✅ Switches/Routers → Local server
- ✅ No version matching needed!

**How to enable:**
```
1. GNS3: Edit → Preferences
2. Server → Local server
3. ✅ Enable local server
4. Port: 3080
5. Click OK
```

**Advantages:**
- ⚡ No downloads needed
- ⚡ No version matching
- ⚡ Simpler setup
- ⚡ Works immediately
- ⚡ Better performance

---

### **Solution 2: Downgrade GNS3 Application**

**Match app to VM (easier than upgrading VM):**

**Steps:**
```
1. Check GNS3 VM version (e.g., 2.2.49)
2. Close GNS3
3. Control Panel → Uninstall a program
4. Uninstall GNS3 (current version)
5. Download matching version:
   https://github.com/GNS3/gns3-gui/releases/tag/v2.2.49
6. Install downloaded version
7. Launch GNS3 - versions now match!
```

**Time:** ~10 minutes  
**Download:** ~300 MB

**Advantages:**
- Faster than downloading new VM
- Smaller download
- Keep existing GNS3 VM
- All settings preserved

---

### **Solution 3: Download Matching GNS3 VM**

**Match VM to app (more work):**

**Steps:**
```
1. Check GNS3 app version (Help → About)
2. Download MATCHING GNS3 VM:
   https://gns3.com/software/download-vm
3. Choose VMware version
4. Download (e.g., GNS3.VM.VMware.Workstation.2.2.54.zip)
5. Extract to: Documents\Virtual Machines\GNS3-VM-2.2.54\
6. Open in VMware: File → Open → .ova or .vmx file
7. Import VM
```

**Configure in GNS3:**
```
8. GNS3: Edit → Preferences
9. GNS3 VM → VMware
10. Select new VM from dropdown
11. Set RAM: 4 GB, CPUs: 4
12. Click OK
13. Restart GNS3
```

**Time:** ~30 minutes  
**Download:** ~700 MB

**Disadvantages:**
- Large download
- Time consuming
- Must reconfigure

---

### **Solution 4: Upgrade GNS3 VM (Often Fails)**

**Try to upgrade from within VM:**

**Steps:**
```
1. Start GNS3 VM in VMware
2. Access console
3. Look for "Upgrade" option in menu
4. Follow prompts
```

**⚠️ Usually FAILS with:**
- "Cannot connect to update server"
- Network timeout
- Download errors

**Why it fails:**
- VM network not configured
- Firewall blocking
- Update servers unreachable
- DNS issues in VM

**Not recommended** - rarely works

---

## 📥 **Downloading Correct Versions**

### **GNS3 Application Download:**

**Official releases:**
```
Latest: https://gns3.com/software/download
Specific version: https://github.com/GNS3/gns3-gui/releases
```

**Version naming:**
```
GNS3-2.2.54-all-in-one.exe
       ↑ ↑ ↑
    MAJOR.MINOR.PATCH
```

### **GNS3 VM Download:**

**Official VM:**
```
https://gns3.com/software/download-vm
```

**Choose platform:**
- VMware Workstation/Player
- VirtualBox
- Hyper-V
- ESXi

**⚠️ Make sure version matches app!**

---

## 🎯 **Best Practices**

### **When Setting Up New Lab:**

**Option A: Use Local Server (Recommended)**
```
1. Install GNS3 (any recent version)
2. Use local server only
3. Skip GNS3 VM entirely
4. No version matching needed!
```

**Option B: Match Versions**
```
1. Decide on version (e.g., 2.2.49)
2. Download GNS3 app 2.2.49
3. Download GNS3 VM 2.2.49
4. Install both
5. Verify versions match
```

### **When Updating Existing Lab:**

**Don't update randomly!**
```
❌ Update GNS3 app alone
❌ Update GNS3 VM alone
✅ Update BOTH together
✅ Or don't update at all if working
```

### **Version Update Strategy:**

**If lab is working:**
```
DON'T UPDATE!
"If it ain't broke, don't fix it"
```

**If you must update:**
```
1. Take VM snapshots first
2. Export working projects
3. Update both app and VM
4. Test immediately
5. Rollback if issues
```

---

## 📊 **Version Compatibility Matrix**

| GNS3 App | GNS3 VM | Status | Action |
|----------|---------|--------|--------|
| 2.2.54 | 2.2.54 | ✅ OK | Use as is |
| 2.2.54 | 2.2.49 | ❌ MISMATCH | Fix needed |
| 2.2.49 | 2.2.49 | ✅ OK | Use as is |
| 2.2.49 | 2.2.48 | ❌ MISMATCH | Fix needed |
| 2.2.x | None (local) | ✅ OK | Local server |

---

## 🛠️ **Diagnostic Commands**

### **Check What You Have:**

```powershell
# GNS3 application version
Write-Host "Checking GNS3 version..."
& "C:\Program Files\GNS3\gns3.exe" --version

# GNS3 VM in VMware
Write-Host "`nChecking GNS3 VMs..."
Get-ChildItem "$env:USERPROFILE\Documents\Virtual Machines" -Directory | 
    Where-Object { $_.Name -like "*GNS3*" } |
    Select-Object Name, LastWriteTime

# Local server status
Write-Host "`nGNS3 config location:"
Write-Host "$env:APPDATA\GNS3\2.2"
```

### **Fix Version Mismatch:**

```powershell
# Quick fix: Enable local server
Write-Host "To use local server instead of VM:"
Write-Host "1. GNS3: Edit → Preferences"
Write-Host "2. Server → Local server"
Write-Host "3. ✅ Enable local server"
Write-Host "4. Click OK"
```

---

## 💡 **For This Security Lab**

### **Recommended Setup:**

**Use local server - no VM needed!**

**Why this works:**
```
Your lab components:
├── Kali Linux         → VMware VM (not GNS3 appliance)
├── Metasploitable     → VMware VM (not GNS3 appliance)
├── OPNsense           → VMware VM (not GNS3 appliance)
├── Ubuntu Server      → VMware VM (not GNS3 appliance)
├── Switches           → Local server (lightweight)
├── Routers            → Local server (lightweight)
└── Cloud/NAT          → Local server (built-in)
```

**None of these need GNS3 VM!**

**Benefits:**
- ✅ No version matching headaches
- ✅ Simpler setup
- ✅ Better performance
- ✅ One less thing to manage
- ✅ Fewer troubleshooting issues

---

## 📝 **Version Management Checklist**

```
BEFORE INSTALLATION:
☐ Decide: VM or local server?
☐ If VM: Check latest matching versions
☐ Download GNS3 app and VM together
☐ Verify version numbers match

DURING INSTALLATION:
☐ Install GNS3 app first
☐ Note exact version installed
☐ Download SAME version VM
☐ Import VM to VMware
☐ Configure in GNS3

AFTER INSTALLATION:
☐ Verify: Help → About shows matching versions
☐ Test: Add a simple switch
☐ If error: Check versions match
☐ Document versions used

DURING USE:
☐ Don't update randomly
☐ If updating: Update both together
☐ Take snapshots before updates
☐ Test after any version change
```

---

## 🎓 **For Students**

### **Version Mismatch Error?**

**Don't panic! Simple fix:**

**Quick solution (recommended):**
```
Use local server instead!
Edit → Preferences → Server → Local server → ✅ Enable
```

**Alternative solutions:**
- Downgrade GNS3 app to match VM
- Download matching GNS3 VM

### **Prevention:**

**Before starting lab:**
- Check what versions instructor is using
- Download SAME versions
- Or plan to use local server from start

---

## 🔗 **Useful Links**

**Official Downloads:**
- GNS3 App: https://gns3.com/software/download
- GNS3 VM: https://gns3.com/software/download-vm
- All Releases: https://github.com/GNS3/gns3-gui/releases

**Documentation:**
- GNS3 Docs: https://docs.gns3.com/
- Local Server: https://docs.gns3.com/docs/using-gns3/beginners/the-gns3-gui/

---

**Remember: For this security lab, local server is the easiest path!**

---

## ⚠️ **BONUS: "VM Appears in Use" Error**

### **Common Error When Using GNS3 VM:**

**Error message:**
```
"The VM appears in use"
"GNS3 VM is already being used"
```

### **Cause:**
VMware Workstation/Player is open → Locks the GNS3 VM → GNS3 can't access it

### **Solution:**
```
1. Close VMware completely
2. Close GNS3
3. Wait 5 seconds
4. Open ONLY GNS3
5. Works!
```

### **The Golden Rule:**
**NEVER have both VMware AND GNS3 open at the same time** (when using GNS3 VM)

**Or:** Use local server and avoid this problem entirely! ✅

---

**Created:** November 13, 2025  
**Updated:** November 13, 2025 (Added VM conflict warning)  
**Purpose:** Version management and troubleshooting  
**Audience:** Students and instructors

