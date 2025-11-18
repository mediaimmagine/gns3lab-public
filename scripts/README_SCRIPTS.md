# GNS3 Management Scripts

Simple PowerShell scripts to safely start and stop GNS3, handling lock files and conflicts automatically.

---

## 📋 **Available Scripts**

### **1. Start-GNS3.ps1**
Safely starts GNS3 after checking and cleaning up any lock files or conflicts.

### **2. Stop-GNS3.ps1**
Safely stops GNS3 and releases all lock files.

---

## 🚀 **Usage**

### **Starting GNS3**

```powershell
# Navigate to scripts folder
cd C:\Users\<YourUsername>\Documents\gns3securitylab\scripts

# Run the start script
.\Start-GNS3.ps1
```

**What it does:**
- ✅ Checks if GNS3 is already running
- ✅ Checks if VMware Player is running (warns about conflicts)
- ✅ Finds and removes any lock files
- ✅ Stops any stuck GNS3 VM processes
- ✅ Starts GNS3 cleanly

### **Stopping GNS3**

```powershell
# Navigate to scripts folder
cd C:\Users\<YourUsername>\Documents\gns3securitylab\scripts

# Run the stop script
.\Stop-GNS3.ps1
```

**What it does:**
- ✅ Gracefully stops GNS3 processes
- ✅ Stops GNS3 VM processes
- ✅ Removes all lock files
- ✅ Verifies clean shutdown

---

## ⚡ **Quick Access (Create Shortcuts)**

### **Option 1: Desktop Shortcuts**

**For Start-GNS3:**
1. Right-click on desktop → New → Shortcut
2. Target: `powershell.exe -ExecutionPolicy Bypass -File "C:\Users\<YourUsername>\Documents\gns3securitylab\scripts\Start-GNS3.ps1"`
3. Name: "Start GNS3"
4. Click Finish

**For Stop-GNS3:**
1. Right-click on desktop → New → Shortcut
2. Target: `powershell.exe -ExecutionPolicy Bypass -File "C:\Users\<YourUsername>\Documents\gns3securitylab\scripts\Stop-GNS3.ps1"`
3. Name: "Stop GNS3"
4. Click Finish

### **Option 2: Add to PATH (Advanced)**

If you want to run scripts from anywhere:

```powershell
# Add scripts folder to PATH (run as Administrator)
$scriptsPath = "C:\Users\<YourUsername>\Documents\gns3securitylab\scripts"
$currentPath = [Environment]::GetEnvironmentVariable("Path", "User")
[Environment]::SetEnvironmentVariable("Path", "$currentPath;$scriptsPath", "User")

# Then you can run from anywhere:
Start-GNS3.ps1
Stop-GNS3.ps1
```

---

## 🔧 **Troubleshooting**

### **"Execution Policy" Error**

If you get an execution policy error:

```powershell
# Run this once (as Administrator):
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### **Script Not Found**

Make sure you're in the correct directory:

```powershell
# Check current location
Get-Location

# Navigate to scripts folder
cd C:\Users\<YourUsername>\Documents\gns3securitylab\scripts

# List scripts
Get-ChildItem *.ps1
```

### **GNS3 Path Not Found**

If GNS3 is installed in a different location, edit the script:

1. Open `Start-GNS3.ps1` in a text editor
2. Find the line: `$gns3Path = "C:\Program Files\GNS3\gns3.exe"`
3. Change to your GNS3 installation path
4. Save the file

---

## 📝 **What the Scripts Check**

### **Start-GNS3.ps1 checks:**
- ✅ GNS3 already running?
- ✅ VMware Player running? (conflict warning)
- ✅ Lock files in GNS3 VM folders
- ✅ Stuck GNS3 VM processes
- ✅ GNS3 installation path

### **Stop-GNS3.ps1 checks:**
- ✅ Running GNS3 processes
- ✅ Running GNS3 VM processes
- ✅ Lock files to remove
- ✅ Clean shutdown verification

---

## 🎯 **Recommended Workflow**

**Daily use:**

```
Morning:
1. Double-click "Start GNS3" shortcut
2. Wait for script to complete
3. Open your GNS3 project
4. Work on your lab

End of day:
1. Save your GNS3 project
2. Double-click "Stop GNS3" shortcut
3. Wait for script to complete
4. Close computer or switch to VMware
```

---

## 💡 **Tips**

- **Always use the scripts** instead of manually closing GNS3
- **Wait for scripts to complete** before opening/closing other applications
- **Check script output** for any warnings or errors
- **Use shortcuts** for quick access

---

## 🔒 **Security Note**

These scripts:
- ✅ Only modify GNS3-related files
- ✅ Only stop GNS3 and VMware processes
- ✅ Only remove `.lck` lock files
- ✅ Do NOT modify system settings
- ✅ Safe to run anytime

---

**Created:** Current Session  
**Purpose:** Simplify GNS3 startup and shutdown  
**Status:** Ready to use






