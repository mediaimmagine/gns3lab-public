# ⚡ Quick Reference - GNS3 Management Scripts

**For Students - Quick Start Guide**

---

## 🚀 **Daily Workflow**

### **Starting Your Lab Session:**

```powershell
# Option 1: Double-click this file
Start-GNS3.bat

# Option 2: Run in PowerShell
cd C:\Users\<YourUsername>\Documents\gns3securitylab\scripts
.\Start-GNS3.ps1
```

**That's it!** The script handles everything automatically.

---

### **Ending Your Lab Session:**

```powershell
# Option 1: Double-click this file
Stop-GNS3.bat

# Option 2: Run in PowerShell
.\Stop-GNS3.ps1
```

**Clean shutdown!** All locks released.

---

## 📍 **Scripts Location**

```
C:\Users\<YourUsername>\Documents\gns3securitylab\scripts\
```

**Files:**
- `Start-GNS3.ps1` - PowerShell script
- `Start-GNS3.bat` - Double-click to run
- `Stop-GNS3.ps1` - PowerShell script
- `Stop-GNS3.bat` - Double-click to run

---

## ✅ **What the Scripts Do**

### **Start-GNS3.ps1:**
- ✅ Checks if GNS3 is already running
- ✅ Detects VMware Player conflicts
- ✅ Removes lock files automatically
- ✅ Stops stuck processes
- ✅ Starts GNS3 cleanly

### **Stop-GNS3.ps1:**
- ✅ Gracefully stops GNS3
- ✅ Stops GNS3 VM processes
- ✅ Removes all lock files
- ✅ Verifies clean shutdown

---

## 🎯 **When to Use**

**Use Start-GNS3 when:**
- Starting a new lab session
- Getting "VM already in use" error
- GNS3 won't start
- Lock files are blocking access

**Use Stop-GNS3 when:**
- Finishing your lab session
- Switching to VMware
- GNS3 is stuck or frozen
- Need to clean up locks

---

## 💡 **Pro Tips**

1. **Create desktop shortcuts:**
   - Right-click `Start-GNS3.bat` → Send to → Desktop
   - Right-click `Stop-GNS3.bat` → Send to → Desktop
   - Double-click anytime!

2. **Always use the scripts:**
   - Prevents 90% of "VM in use" errors
   - Saves time troubleshooting
   - Ensures clean startup/shutdown

3. **If scripts don't work:**
   - Check PowerShell execution policy
   - See `scripts/README_SCRIPTS.md` for troubleshooting

---

## 📖 **More Information**

- **Full documentation:** `scripts/README_SCRIPTS.md`
- **Troubleshooting:** `COMMON_ISSUES_AND_SOLUTIONS.md`
- **VMware conflicts:** `VMWARE_GNS3_COEXISTENCE.md`

---

**Quick Start:** Just double-click `Start-GNS3.bat` and you're ready! 🚀






