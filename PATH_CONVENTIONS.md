# Path Conventions - Important Information

**For Students and Users**

---

## 📁 Understanding Paths in This Documentation

This documentation uses **generic placeholders** for paths that are specific to your Windows user account.

---

## 🔑 **Path Placeholder: `<YourUsername>`**

Throughout all documentation files, you will see paths like:

```
C:\Users\<YourUsername>\Documents\
C:\Users\<YourUsername>\Downloads\
C:\Users\<YourUsername>\GNS3\
```

### ⚠️ **IMPORTANT: Replace `<YourUsername>` with YOUR actual Windows username!**

---

## 🎯 **How to Find Your Username**

### Method 1: Check Your Current Path
Open PowerShell or Command Prompt and run:

```powershell
echo %USERNAME%
```

Or in PowerShell:

```powershell
$env:USERNAME
```

This will display your Windows username.

### Method 2: Look at Your Current Directory
When you open a terminal, you'll see something like:

```
C:\Users\JohnDoe>
```

In this example, `JohnDoe` is your username.

### Method 3: Check File Explorer
1. Open File Explorer
2. Look at the navigation bar
3. You'll see: `C:\Users\[YourUsername]`

---

## 📝 **Examples of Path Replacement**

### Example 1: Downloads Folder
**Generic path in documentation:**
```
C:\Users\<YourUsername>\Downloads\GNS3_Lab_VMs\
```

**If your username is "student01":**
```
C:\Users\student01\Downloads\GNS3_Lab_VMs\
```

**If your username is "JohnDoe":**
```
C:\Users\JohnDoe\Downloads\GNS3_Lab_VMs\
```

### Example 2: Documents Folder
**Generic path in documentation:**
```
C:\Users\<YourUsername>\Documents\Virtual Machines\
```

**If your username is "student01":**
```
C:\Users\student01\Documents\Virtual Machines\
```

### Example 3: GNS3 Projects
**Generic path in documentation:**
```
C:\Users\<YourUsername>\GNS3\projects\
```

**If your username is "student01":**
```
C:\Users\student01\GNS3\projects\
```

---

## 💡 **Using PowerShell Variables (Advanced)**

Instead of manually replacing paths, you can use PowerShell environment variables:

### Instead of typing the full path:
```powershell
cd C:\Users\student01\Documents\gns3securitylab
```

### Use the variable:
```powershell
cd $env:USERPROFILE\Documents\gns3securitylab
```

### Common PowerShell Variables:
- `$env:USERPROFILE` = `C:\Users\<YourUsername>`
- `$env:USERNAME` = Your username only
- `$env:HOMEDRIVE` = `C:`
- `$env:HOMEPATH` = `\Users\<YourUsername>`

---

## 📋 **Common Paths You'll Use**

Here are the most common paths in this project (replace `<YourUsername>` with your actual username):

### Project Files
```
C:\Users\<YourUsername>\Documents\gns3securitylab\
```

### Downloaded VMs
```
C:\Users\<YourUsername>\Downloads\GNS3_Lab_VMs\
```

### VMware Virtual Machines
```
C:\Users\<YourUsername>\Documents\Virtual Machines\
```

### GNS3 Projects
```
C:\Users\<YourUsername>\GNS3\projects\
```

### GNS3 Installation
```
C:\Program Files\GNS3\
```
*(This path is the same for everyone - no username needed)*

---

## 🎓 **For Instructors**

When distributing this documentation to students:

1. **Inform students** about the `<YourUsername>` placeholder
2. **Direct them** to this `PATH_CONVENTIONS.md` file
3. **Remind them** to check their actual Windows username
4. **Suggest they** use PowerShell variables for flexibility

---

## 🔧 **Quick Reference Card**

Print or display this for students:

```
┌─────────────────────────────────────────────────────┐
│  PATH REPLACEMENT QUICK REFERENCE                   │
├─────────────────────────────────────────────────────┤
│                                                     │
│  Find your username:                                │
│    Open PowerShell → Type: $env:USERNAME           │
│                                                     │
│  In Documentation:                                  │
│    C:\Users\<YourUsername>\                        │
│                                                     │
│  Replace with YOUR username:                        │
│    C:\Users\[YOUR_ACTUAL_USERNAME]\                │
│                                                     │
│  Example:                                           │
│    If username = "student01"                        │
│    Then: C:\Users\student01\                       │
│                                                     │
└─────────────────────────────────────────────────────┘
```

---

## ⚠️ **Common Mistakes to Avoid**

### ❌ Mistake 1: Leaving the Placeholder
**Wrong:**
```
cd C:\Users\<YourUsername>\Documents\
```
**Error:** System will look for a user literally named `<YourUsername>`

### ❌ Mistake 2: Using Someone Else's Username
**Wrong:** (If your username is "student02")
```
cd C:\Users\student01\Documents\
```
**Error:** You won't have permission to access another user's folders

### ❌ Mistake 3: Using Incorrect Case
**Usually OK on Windows, but inconsistent:**
```
C:\users\Student01\Documents\  (lowercase 'users')
```
**Better:**
```
C:\Users\Student01\Documents\  (standard Windows case)
```

### ✅ Correct Usage
**Right:**
```
# First, check your username:
$env:USERNAME

# Then use YOUR username in paths:
cd C:\Users\YourActualUsername\Documents\
```

---

## 🧪 **Verify Your Paths**

Use these commands to verify your paths exist:

```powershell
# Check your Documents folder
Test-Path "$env:USERPROFILE\Documents" 

# Check your Downloads folder
Test-Path "$env:USERPROFILE\Downloads"

# Check GNS3 installation
Test-Path "C:\Program Files\GNS3"

# List your Virtual Machines
Get-ChildItem "$env:USERPROFILE\Documents\Virtual Machines"
```

Each should return `True` or list files/folders if the path exists.

---

## 📚 **Additional Resources**

- Windows File Paths: https://docs.microsoft.com/en-us/windows/win32/fileio/naming-a-file
- PowerShell Environment Variables: https://docs.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_environment_variables
- GNS3 Documentation: https://docs.gns3.com/

---

## 💬 **Still Confused?**

If you're unsure about your paths:

1. Open **PowerShell**
2. Run: `$env:USERPROFILE`
3. This shows your base user folder
4. Replace `C:\Users\<YourUsername>` with this value

**Example:**
```powershell
PS> $env:USERPROFILE
C:\Users\student01

# Now you know to use:
C:\Users\student01\Documents\gns3securitylab\
```

---

## 📝 **Summary**

- ✅ `<YourUsername>` = **Placeholder** for YOUR Windows username
- ✅ Find your username: `$env:USERNAME` in PowerShell
- ✅ Replace ALL instances of `<YourUsername>` with your actual username
- ✅ Use `$env:USERPROFILE` in PowerShell for automatic path resolution
- ✅ When in doubt, use Tab completion in PowerShell to verify paths

---

**This convention makes the documentation portable and usable by any student or instructor!**

---

**Last Updated:** November 13, 2025  
**Purpose:** Explain path conventions for multi-user documentation  
**Audience:** Students, instructors, and all users of this lab guide

