# How to Download Kali Linux VMware Image

**URL:** https://www.kali.org/get-kali/#kali-virtual-machines

---

## ⚠️ **CRITICAL: Download to Correct Location!**

**BEFORE downloading, create the proper folder structure:**

```powershell
# Create destination folder FIRST
New-Item "$env:USERPROFILE\Documents\Virtual Machines\Kali-Linux-2025" -ItemType Directory -Force
```

**Then download/extract Kali directly to:**
```
C:\Users\<YourUsername>\Documents\Virtual Machines\Kali-Linux-2025\
```

**⚠️ DO NOT download to Downloads folder!** GNS3 won't see it there!

**See:** `COMMON_ISSUES_AND_SOLUTIONS.md` for why this matters.

---

## 🎯 **EXACT STEPS - What to Click**

### Step 1: Find the Right Section
On the Kali page, scroll down until you see:
```
📦 Virtual Machines
Pre-built virtual machines for various platforms
```

### Step 2: Look for These Tabs
You'll see several tabs/buttons:
- VirtualBox
- **VMware** ← **CLICK THIS ONE!** ⭐
- QEMU
- Hyper-V

### Step 3: Click the VMware Tab
Under the VMware section, you'll see:

```
┌─────────────────────────────────────┐
│ Kali Linux VMware Images            │
├─────────────────────────────────────┤
│                                     │
│ 📥 64-bit (AMD64)                   │
│    Recommended                      │
│    ↓ Download                       │  ← **CLICK THIS!** ⭐
│                                     │
│ Torrent available                   │
│ SHA256Sum                           │
└─────────────────────────────────────┘
```

### Step 4: What You're Downloading
**File name will be something like:**
- `kali-linux-2024.3-vmware-amd64.7z`
- `kali-linux-2024.4-vmware-amd64.7z`
- Or similar (version number may vary)

**File size:** ~2.5-3.5 GB

---

## ✅ **Quick Checklist - Make Sure You're Downloading the RIGHT File**

Look for these keywords in the download:
- ✅ **VMware** (not VirtualBox, not QEMU)
- ✅ **amd64** or **64-bit** (not 32-bit)
- ✅ **Pre-built** or **Virtual Machine** (not installer ISO)
- ✅ File extension: **.7z** (compressed archive)

---

## ❌ **WRONG Downloads to AVOID**

**DON'T download these:**
- ❌ "Installer Images" (ISO files) - These require manual installation
- ❌ "Bare Metal" - For physical computers
- ❌ "Cloud Images" - For cloud platforms
- ❌ "ARM Images" - For ARM processors
- ❌ "Raspberry Pi" - For Pi devices
- ❌ "Mobile" - For phones
- ❌ VirtualBox version (unless you're using VirtualBox)

---

## 🔍 **Visual Guide - What the Page Looks Like**

### Top of the Page
```
┌────────────────────────────────────────┐
│ Get Kali                               │
│ ┌────┬────┬────┬────┬────┬────┐       │
│ │ISO │VM  │WSL │ARM │Mobile│Cloud│    │
│ └────┴────┴────┴────┴────┴────┘       │
└────────────────────────────────────────┘
```

### Scroll Down to "Virtual Machines" Section
```
┌────────────────────────────────────────┐
│ 📦 Virtual Machines                    │
│                                        │
│ Pre-built virtual machines for easy    │
│ deployment                             │
│                                        │
│ ┌─────────────────────────────┐       │
│ │ VirtualBox │ VMware │ QEMU  │       │  ← **CLICK "VMware" TAB**
│ └─────────────────────────────┘       │
│                                        │
│ [Shows VMware download options]        │
│                                        │
│ 📥 64-bit (AMD64)                      │  ← **CLICK "Download" BUTTON**
│    ↓ Download                          │
│                                        │
│ Size: ~2.8 GB                          │
│ SHA256Sum: [long hash]                 │
└────────────────────────────────────────┘
```

---

## 📥 **After Clicking Download**

### What Happens:
1. Your browser will start downloading
2. File will be saved to: `C:\Users\<YourUsername>\Downloads\`
3. File name: `kali-linux-2024.x-vmware-amd64.7z`
4. Size: ~2.5-3.5 GB
5. Time: 5-30 minutes (depending on internet speed)

### What to Do While Downloading:
- Move file to: `C:\Users\<YourUsername>\Downloads\GNS3_Lab_VMs\`
- Continue downloading other VMs
- Read the setup documentation

---

## 🔐 **Optional: Verify Download (Recommended)**

After download completes, verify the file:

```powershell
# Check file size
Get-Item "C:\Users\<YourUsername>\Downloads\kali-linux-2024.*-vmware-amd64.7z" | 
    Select-Object Name, @{N='Size(GB)';E={[math]::Round($_.Length/1GB,2)}}

# Should show: 2.5-3.5 GB

# Verify SHA256 checksum (compare with website)
Get-FileHash "C:\Users\<YourUsername>\Downloads\kali-linux-2024.*-vmware-amd64.7z" -Algorithm SHA256
```

---

## 📦 **After Download - What to Do**

### 1. Extract the Archive
```
1. Install 7-Zip if you don't have it: https://www.7-zip.org/
2. Right-click the downloaded .7z file
3. Select: 7-Zip → Extract to "kali-linux-2024.x-vmware-amd64\"
4. Wait for extraction (~5 minutes)
```

### 2. Move to Virtual Machines Folder
```
Source: C:\Users\<YourUsername>\Downloads\kali-linux-2024.x-vmware-amd64\
Target: C:\Users\<YourUsername>\Documents\Virtual Machines\Kali_Linux\
```

### 3. What Files You'll Have
```
Kali_Linux\
├─ Kali-Linux-2024.x-vmware-amd64.vmx  ← Main VM file
├─ Kali-Linux-2024.x-vmware-amd64.vmdk ← Virtual disk
├─ Kali-Linux-2024.x-vmware-amd64.vmsd
├─ Kali-Linux-2024.x-vmware-amd64.vmxf
└─ ... (other files)
```

---

## 💡 **Default Credentials (Important!)**

When you start Kali Linux:
- **Username:** `kali`
- **Password:** `kali`

**Write these down!** You'll need them to log in.

---

## 🚨 **Troubleshooting**

### Can't Find VMware Tab?
- Scroll down more on the page
- Look for "Virtual Machines" section
- It's below the "Installer Images" section

### Download Button Not Working?
- Try a different browser
- Disable ad-blocker temporarily
- Try the "Torrent" option instead

### File Size Wrong?
- Check if download completed
- Expected: 2.5-3.5 GB
- If much smaller, re-download

### Can't Extract .7z File?
- Install 7-Zip: https://www.7-zip.org/
- Or use WinRAR
- Or use Windows built-in (right-click → Extract All)

---

## 🎯 **Quick Summary**

**What to download:**
- ✅ Go to: https://www.kali.org/get-kali/#kali-virtual-machines
- ✅ Click: "VMware" tab
- ✅ Click: "Download" under "64-bit (AMD64)"
- ✅ File: `kali-linux-2024.x-vmware-amd64.7z`
- ✅ Size: ~2.5-3.5 GB

**What NOT to download:**
- ❌ Installer ISO
- ❌ VirtualBox version
- ❌ ARM/Mobile/Cloud versions
- ❌ 32-bit version

---

## 📞 **Still Confused?**

Look for these EXACT words on the page:
1. "Virtual Machines" (section heading)
2. "VMware" (tab to click)
3. "64-bit" or "AMD64"
4. "Download" button
5. File ending in `.7z`

**If you see all of these, you're in the right place!**

---

## ⏭️ **After Kali Download**

Once Kali is downloading, move on to download:
1. ✅ Kali Linux ← **Currently downloading**
2. ⏭️ OPNsense (quick, 500 MB)
3. ⏭️ Metasploitable 2 (quick, 800 MB)
4. ⏭️ Ubuntu Server (medium, 1.5 GB)

---

**🎉 You're downloading the right file if it says "VMware" and "64-bit" and ends in .7z!**

*Default credentials: kali / kali*

---

*Created: November 10, 2025*  
*For: GNS3 Security Lab Setup*


