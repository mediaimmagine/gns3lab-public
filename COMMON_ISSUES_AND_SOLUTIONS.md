# Common Issues and Solutions

**Purpose:** Document common problems students encounter and their solutions

---

## ⚠️ **ISSUE #1: VMs Don't Appear in GNS3 Dropdown** 🔥 MOST COMMON!

### **Symptoms:**
- VMs are registered in VMware (visible in VMware library)
- VMs appear in VMware inventory file
- But VMs **don't show** in GNS3 Preferences → VMware → VMware VMs dropdown
- Old VMs show up, but newly added ones don't

### **Root Cause:**
**GNS3 only scans VMs in the standard Virtual Machines directory!**

VMware will register VMs from ANY location, but GNS3 has a hardcoded path:
```
C:\Users\<YourUsername>\Documents\Virtual Machines\
```

### **How It Happens:**
1. Student downloads VM to `Downloads\` folder
2. Student extracts VM there
3. Student opens VM in VMware → VM registers successfully
4. VMware inventory now points to `Downloads\GNS3_Lab_VMs\Kali\...`
5. GNS3 doesn't scan Downloads folder → VM not visible in GNS3

### **Solution:**

#### Step 1: Move VMs to Correct Location
```powershell
# Move Kali Linux
Move-Item "C:\Users\<YourUsername>\Downloads\GNS3_Lab_VMs\Kali_Linux\kali-linux-*" `
          "C:\Users\<YourUsername>\Documents\Virtual Machines\Kali-Linux-2025"

# Move Metasploitable
Move-Item "C:\Users\<YourUsername>\Downloads\GNS3_Lab_VMs\Metasploitable2" `
          "C:\Users\<YourUsername>\Documents\Virtual Machines\Metasploitable2"
```

#### Step 2: Update VMware Inventory
Close VMware, then manually edit:
```
C:\Users\<YourUsername>\AppData\Roaming\VMware\inventory.vmls
```

Change paths from:
```
vmlist0.config = "C:/Users/<YourUsername>/Downloads/..."
```

To:
```
vmlist0.config = "C:/Users/<YourUsername>/Documents/Virtual Machines/..."
```

#### Step 3: Restart GNS3
```powershell
# Close GNS3
Stop-Process -Name "gns3" -Force

# Restart GNS3
Start-Process "C:\Program Files\GNS3\gns3.exe"
```

#### Step 4: Verify
- Edit → Preferences → VMware → VMware VMs → New
- VMs should now appear in dropdown!

### **Prevention:**
**ALWAYS download and extract VMs directly to:**
```
C:\Users\<YourUsername>\Documents\Virtual Machines\
```

---

## ⚠️ **ISSUE #2: VMware Process Hangs (vmware-vmx Won't Stop)**

### **Symptoms:**
- `vmware-vmx` process stays running after shutting down VMs
- Process uses significant RAM (1+ GB)
- Can't kill process even with Task Manager
- "Access Denied" when trying to stop it

### **Root Cause:**
- VM was force-killed instead of gracefully shut down
- GNS3 crashed while VM was running
- VM is suspended (not fully stopped)
- File locks not released

### **Solution:**

#### Method 1: Graceful Shutdown (Try First)
1. Open VMware Workstation/Player
2. Find any running/suspended VMs
3. Right-click → Power → Shut Down Guest
4. Wait for complete shutdown
5. Close VMware

#### Method 2: Force Kill (If Graceful Fails)
```powershell
# Run PowerShell as Administrator
Stop-Process -Name "vmware-vmx" -Force

# If that fails, kill by PID
Stop-Process -Id [ProcessID] -Force
```

#### Method 3: Remove Lock Files
Close VMware, then:
```powershell
# Remove all .lck directories
Get-ChildItem "$env:USERPROFILE\Documents\Virtual Machines" -Recurse -Directory -Filter "*.lck" | Remove-Item -Recurse -Force
```

#### Method 4: Restart Computer
If all else fails, restart to clear all locks.

### **Prevention:**
- Always shut down VMs gracefully
- Close GNS3 properly (stop all nodes first)
- Don't force-kill VMware while VMs are running
- Use "Shut Down Guest" not "Power Off"

---

## ⚠️ **ISSUE #3: GNS3 and VMware Conflict** 🔥 **"VM Already in Use" Error**

### **Symptoms:**
- VM won't start in VMware: "VM is already in use"
- VM won't start in GNS3: "The VM appears in use" or "VM is already being used"
- Both programs fighting for VM control
- Lock files preventing access

### **Root Cause:**
Only one program can control a VM at a time. Lock files (`.lck`) are created when a VM is accessed.

### **Solution:**

#### **⭐ RECOMMENDED: Use the Automated Scripts**

**The easiest solution - use the provided scripts:**

**To start GNS3 safely:**
```powershell
cd C:\Users\<YourUsername>\Documents\gns3securitylab\scripts
.\Start-GNS3.ps1
```

**Or double-click:** `Start-GNS3.bat`

**To stop GNS3 safely:**
```powershell
.\Stop-GNS3.ps1
```

**Or double-click:** `Stop-GNS3.bat`

**What the scripts do automatically:**
- ✅ Check for VMware conflicts
- ✅ Remove lock files
- ✅ Stop stuck processes
- ✅ Start/stop GNS3 cleanly

📖 **See:** [`scripts/README_SCRIPTS.md`](scripts/README_SCRIPTS.md) for full documentation

#### **Manual Solution (If Scripts Not Available):**

**Proper Workflow:**
```
To use VMware:
1. Close GNS3 (stop all nodes first)
2. Wait 10 seconds
3. Open VMware
4. Work with VMs
5. Close VMware

To use GNS3:
1. Close VMware
2. Wait 10 seconds
3. Open GNS3
4. Import/use VMs
```

**If you get "VM in use" error:**
```powershell
# Close both applications
Stop-Process -Name "vmplayer","vmware","gns3","gns3server" -Force -ErrorAction SilentlyContinue

# Wait for locks to release
Start-Sleep -Seconds 5

# Remove lock files
$vmPaths = @(
    "$env:USERPROFILE\Documents\Virtual Machines\GNS3 VM ESAME",
    "$env:USERPROFILE\Documents\Virtual Machines\GNS3 GENERICA"
)
foreach ($path in $vmPaths) {
    if (Test-Path $path) {
        Remove-Item -Path "$path\*.lck" -Recurse -Force -ErrorAction SilentlyContinue
    }
}

# Now start GNS3
Start-Process "C:\Program Files\GNS3\gns3.exe"
```

**NEVER have both open simultaneously for VM configuration!**

(They can both run when GNS3 is using VMware's API, but not during import/setup)

### **Prevention:**
- ✅ **Use Start-GNS3.ps1 and Stop-GNS3.ps1 scripts** - They handle everything automatically!
- Close VMware before importing VMs to GNS3
- Close GNS3 before testing VMs in VMware
- One at a time during setup phase

---

## ⚠️ **ISSUE #4: VM Downloaded to Wrong Location**

### **Symptoms:**
- Downloaded Kali to Downloads folder
- Can open in VMware fine
- But doesn't appear in GNS3

### **Root Cause:**
See Issue #1 - wrong location!

### **Solution:**
Move to correct location BEFORE opening in VMware:

```powershell
# Create proper structure
$vmPath = "$env:USERPROFILE\Documents\Virtual Machines"

# Move VM (before opening in VMware!)
Move-Item "C:\Users\<YourUsername>\Downloads\kali-*" "$vmPath\Kali-Linux-2025"
```

Then open in VMware from the new location.

### **Prevention:**
**ALWAYS download directly to:**
```
C:\Users\<YourUsername>\Documents\Virtual Machines\
```

Or if you must download to Downloads first, **move immediately** before opening!

---

## ⚠️ **ISSUE #5: VMware Inventory File Missing**

### **Symptoms:**
- No VMs show in VMware library
- Opening .vmx files doesn't register them
- GNS3 sees no VMs

### **Root Cause:**
VMware inventory file doesn't exist or is corrupted.

### **Solution:**

#### Create Inventory Manually:
```powershell
# Create file
$invPath = "$env:APPDATA\VMware\inventory.vmls"
New-Item $invPath -ItemType File -Force
```

Add content:
```
.encoding = "UTF-8"
index.count = "1"

vmlist0.config = "C:/Users/<YourUsername>/Documents/Virtual Machines/Kali-Linux-2025/kali-linux.vmx"
vmlist0.DisplayName = "Kali-Linux-2025"
vmlist0.ItemID = "1"
vmlist0.SeqID = "1"
vmlist0.IsFavorite = "TRUE"
vmlist0.CfgVersion = "8"
vmlist0.State = "poweroff"
```

Restart VMware to read new inventory.

---

## ⚠️ **ISSUE #6: Network Adapter Not Allowed**

### **Symptoms:**
- VM imported to GNS3
- Can't connect to other devices
- Network doesn't work in lab

### **Root Cause:**
Forgot to enable "Allow GNS3 to use any configured VMware adapter"

### **Solution:**
1. GNS3: Edit → Preferences
2. VMware → VMware VMs
3. Select the VM
4. Click: Edit
5. ✅ Check the adapter option (see wording variations below)
6. Click: OK

**⚠️ Note: This option may have different wording depending on GNS3 version:**
- "Allow GNS3 to use any configured VMware adapter" (some versions)
- **OR** "Allow GNS3 to override any custom adapter" (other versions)
- **Both mean the same thing!** ✅ Check whichever you see

### **Prevention:**
**ALWAYS enable this option** when importing ANY VM to GNS3!

---

## ⚠️ **ISSUE #7: Not Enough Disk Space**

### **Symptoms:**
- VM won't download completely
- Extraction fails
- VM won't start (disk errors)

### **Root Cause:**
Insufficient disk space.

### **Requirements:**
```
Kali Linux:        ~15 GB
Metasploitable:    ~2 GB
OPNsense:          ~2 GB (ISO) + 20 GB (installed)
Ubuntu Server:     ~2 GB (ISO) + 25 GB (installed)
Working space:     ~10 GB buffer
────────────────────────────────
TOTAL NEEDED:      ~75 GB
```

### **Solution:**
```powershell
# Check available space
Get-PSDrive C | Select-Object @{N='Free(GB)';E={[math]::Round($_.Free/1GB,2)}}

# If insufficient: Delete old files, move VMs, or use different drive
```

---

## ⚠️ **ISSUE #8: "I Copied It" vs "I Moved It"**

### **Symptoms:**
- Dialog asks: "Did you move or copy this VM?"
- Unsure what to choose

### **Solution:**

**Choose "I Copied It" when:**
- ✅ Downloaded from internet
- ✅ Extracted from archive
- ✅ First time opening this VM
- ✅ VM came from another computer

**Choose "I Moved It" when:**
- ✅ YOU moved the VM folder on same computer
- ✅ Relocating existing VM to new folder
- ✅ Organizing your own VMs

**Why it matters:**
- "I Copied It" → Generates new MAC addresses (prevents conflicts)
- "I Moved It" → Keeps same MAC addresses (maintains identity)

**For lab VMs:** ALWAYS choose **"I Copied It"**!

---

## ⚠️ **ISSUE #9: GNS3 Version Mismatch** 🔥 VERY COMMON!

### **Symptoms:**
- Error: "GNS3 version X.X.X is not the same as GNS3 VM version Y.Y.Y"
- Cannot add switches, routers, or other devices
- "Error while creating node from template"
- Devices fail to start

### **Root Cause:**
**GNS3 application and GNS3 VM must be EXACT same version!**

**Example mismatch:**
- GNS3 GUI: 2.2.54
- GNS3 VM: 2.2.49
- Result: ❌ Won't work!

### **How It Happens:**
1. Student installs latest GNS3 (e.g., 2.2.54)
2. Student uses old GNS3 VM from previous course (e.g., 2.2.49)
3. Versions don't match
4. GNS3 refuses to work

### **Solutions:**

#### **Solution 1: Use Local Server (Recommended for this lab)**

**No VM needed for our security lab!**

```
1. In GNS3: Edit → Preferences
2. Server → Local server
3. ✅ Enable local server
4. Click OK
```

**Why this works:**
- Your VMs (Kali, Metasploitable) use VMware directly
- Switches/routers run on local server
- No version matching needed!
- Simpler and faster

**This lab doesn't need GNS3 VM at all!**

#### **Solution 2: Downgrade GNS3 Application**

**Match GNS3 app to VM version (faster than downloading VM):**

```
1. Close GNS3
2. Uninstall current GNS3 (Control Panel → Programs)
3. Download matching version:
   https://github.com/GNS3/gns3-gui/releases/tag/v2.2.49
4. Install older version
5. Launch GNS3 - versions now match!
```

**Advantages:**
- Smaller download (~300 MB vs ~700 MB)
- Faster (10 min vs 30+ min)
- Keep existing VM

#### **Solution 3: Download Matching GNS3 VM**

**Match VM to GNS3 app version:**

```
1. Check GNS3 version: Help → About
2. Download SAME version VM:
   https://gns3.com/software/download-vm
3. Extract to: Documents\Virtual Machines\GNS3-VM-[version]\
4. Open in VMware: File → Open → .vmx file
5. In GNS3: Edit → Preferences → GNS3 VM
6. Select new VM
7. Restart GNS3
```

**Disadvantages:**
- Large download (~700 MB)
- Takes longer
- Must configure new VM

#### **Solution 4: Upgrade GNS3 VM (Often Doesn't Work)**

**Try upgrade from within VM:**
```
1. Start GNS3 VM in VMware
2. Console access
3. Use upgrade option in menu
4. Often fails with "cannot connect" error
```

**⚠️ Usually doesn't work** - internet connection issues in VM

### **Prevention:**

**When installing GNS3:**
```
ALWAYS download matching versions:
✅ GNS3 app: 2.2.49
✅ GNS3 VM:  2.2.49
         ↑         ↑
      MUST MATCH!
```

**Check versions BEFORE starting:**
```powershell
# Check GNS3 app version
& "C:\Program Files\GNS3\gns3.exe" --version

# Check GNS3 VM version
# In GNS3: Help → About → Check all versions
```

### **For This Security Lab:**

**Best approach:**
1. **Use local server** - no VM needed!
2. Skip version matching entirely
3. Everything works without GNS3 VM

**Why:**
- Kali and Metasploitable are VMware VMs (not GNS3 appliances)
- Switches/routers run fine on local server
- No need for GNS3 VM complexity
- Saves time and avoids version issues

### **Version Compatibility Table:**

| GNS3 App | GNS3 VM | Compatible? |
|----------|---------|-------------|
| 2.2.54 | 2.2.54 | ✅ YES |
| 2.2.54 | 2.2.49 | ❌ NO |
| 2.2.49 | 2.2.49 | ✅ YES |
| 2.2.49 | 2.2.48 | ❌ NO |
| 2.2.x | 2.2.x | ✅ Only if x matches |

**Rule:** Must be **EXACT** same version, including minor version!

---

## ⚠️ **ISSUE #10: "GNS3 VM Appears in Use" Error** 🔥 COMMON!

### **Symptoms:**
- Error when starting GNS3: "The VM appears in use"
- "GNS3 VM is already being used by another application"
- Cannot start GNS3 VM
- Red circle in bottom right (VM not connected)

### **Root Cause:**
**VMware and GNS3 both trying to control the same GNS3 VM!**

**What happened:**
1. Student opened VMware Workstation/Player
2. GNS3 VM visible in VMware library
3. Student then opened GNS3
4. Both programs fighting for VM control
5. GNS3 can't start VM → "in use" error

### **Solutions:**

#### **Solution 1: Close VMware** (Quick Fix)

**VMware must be closed when using GNS3:**

```
1. Close VMware Workstation/Player completely
2. Close GNS3 if open
3. Wait 5 seconds
4. Open GNS3
5. GNS3 will control the VM
```

**Why this works:**
- Only ONE program can control a VM at a time
- GNS3 needs exclusive control of GNS3 VM
- VMware being open "reserves" the VM

#### **Solution 2: Restart Both Applications**

**Clear all locks:**

```powershell
# Close both
Stop-Process -Name "vmplayer" -Force
Stop-Process -Name "vmware" -Force
Stop-Process -Name "gns3" -Force

# Wait
Start-Sleep -Seconds 5

# Start only GNS3
Start-Process "C:\Program Files\GNS3\gns3.exe"
```

**Wait 30-60 seconds for GNS3 VM to initialize**

#### **Solution 3: Use Local Server** ⭐ **RECOMMENDED**

**Avoid the problem entirely - no GNS3 VM needed!**

```
1. In GNS3: Edit → Preferences
2. Server → GNS3 VM
3. ⬜ UNCHECK: "Enable GNS3 VM"
4. Server → Local server
5. ✅ CHECK: "Enable local server"
6. Click OK
```

**Benefits:**
- No "VM in use" conflicts ever
- No version matching needed
- VMware and GNS3 can coexist
- Simpler, faster, more reliable

**For this security lab - local server is perfect!**

### **Prevention:**

**When using GNS3 VM:**
```
The Golden Rule:
⚠️ NEVER open VMware while GNS3 is running
⚠️ NEVER open GNS3 while VMware is open

One at a time!
```

**Workflow:**
```
To use GNS3:
1. Make sure VMware is CLOSED
2. Open GNS3
3. GNS3 controls the VM
4. Work on your lab
5. Close GNS3 when done

To use VMware:
1. Make sure GNS3 is CLOSED
2. Open VMware
3. Work with VMs
4. Close VMware when done
```

### **Why This Happens:**

**VM file locking:**
- VMware places lock on `.vmx` file when application opens
- GNS3 needs to access same `.vmx` file
- Operating system prevents dual access
- Result: "in use" error

**This is a Windows/VMware limitation, not a bug!**

### **For This Security Lab:**

**Best approach:**
```
Use local server - problem disappears!

Your lab doesn't need GNS3 VM because:
✅ Kali/Metasploitable are VMware VMs (not GNS3 appliances)
✅ Switches/routers work on local server
✅ No GNS3 VM = No conflicts
```

### **Common Mistakes:**

**❌ Mistake 1:** Opening VMware to "check" VMs while GNS3 is running
**✅ Solution:** Close GNS3 first, or use local server

**❌ Mistake 2:** Manually starting GNS3 VM in VMware
**✅ Solution:** Let GNS3 start it automatically, or use local server

**❌ Mistake 3:** Having both in Windows startup
**✅ Solution:** Remove from startup, start manually as needed

### **Diagnostic:**

**Check what's using the VM:**

```powershell
# Check if VMware is open
Get-Process | Where-Object { $_.ProcessName -eq "vmplayer" -or $_.ProcessName -eq "vmware" }

# Check if GNS3 VM is running
Get-Process | Where-Object { $_.ProcessName -eq "vmware-vmx" }

# Solution: Close everything
Stop-Process -Name "vmplayer","vmware","gns3" -Force
```

---

## 📋 **Quick Troubleshooting Checklist**

When VMs don't appear in GNS3:

```
☐ Are VMs in C:\Users\<YourUsername>\Documents\Virtual Machines\?
☐ Did you open them in VMware first?
☐ Did you choose "I Copied It"?
☐ Are they visible in VMware library?
☐ Is VMware fully closed?
☐ Did you restart GNS3 after registering VMs?
☐ Check inventory file: %APPDATA%\VMware\inventory.vmls
☐ Are paths in inventory correct?
☐ Wait 30 seconds after GNS3 restart?
```

If all checked and still not working:
1. Move VMs to Documents\Virtual Machines\
2. Delete inventory.vmls
3. Restart VMware (rebuilds inventory)
4. Restart GNS3
5. Try again

---

## 🎯 **Best Practices to Avoid Issues**

### 1. **VM Location**
```
ALWAYS use: C:\Users\<YourUsername>\Documents\Virtual Machines\
NEVER use: Downloads, Desktop, or temporary folders
```

### 2. **Download Process**
```
1. Download to Virtual Machines folder directly
2. Extract in place
3. Open in VMware
4. Choose "I Copied It"
5. Close VMware
6. Open GNS3
7. Import VM
```

### 3. **Closing Applications**
```
To close GNS3: Stop all nodes first, then close
To close VMware: Shut down all VMs first, then close
Never force-kill unless absolutely necessary
```

### 4. **Resource Management**
```
Don't start all VMs at once
Monitor disk space regularly
Close unused VMs
Take snapshots before major changes
```

### 5. **Documentation**
```
Document IP addresses assigned
Keep notes on configurations
Screenshot working topologies
Maintain lab journal
```

---

## 🆘 **Still Having Issues?**

### Diagnostic Commands:

```powershell
# Check VM locations
Get-ChildItem "$env:USERPROFILE\Documents\Virtual Machines" -Directory

# Check inventory
Get-Content "$env:APPDATA\VMware\inventory.vmls"

# Check running processes
Get-Process | Where-Object { $_.ProcessName -like "*vmware*" -or $_.ProcessName -like "*gns3*" }

# Check disk space
Get-PSDrive C | Format-Table Name, @{N='Free(GB)';E={[math]::Round($_.Free/1GB,2)}}

# Find all VMX files
Get-ChildItem "$env:USERPROFILE\Documents\Virtual Machines" -Recurse -Filter "*.vmx"
```

---

## 📚 **Related Documentation**

- `VMWARE_VM_REGISTRATION_GUIDE.md` - How to register VMs properly
- `VM_IMPORT_GUIDE.md` - Step-by-step import process
- `VMWARE_PROCESS_MANAGEMENT.md` - Understanding VMware processes
- `PATH_CONVENTIONS.md` - Understanding paths in documentation

---

**Created:** November 13, 2025  
**Purpose:** Document common issues and solutions  
**Target Audience:** Students and instructors

*Learn from these mistakes so you don't have to experience them!*

