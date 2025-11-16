# VM Download Guide - GNS3 Security Lab

**Created:** November 10, 2025  
**Status:** Ready to download

---

## ⚠️ **CRITICAL WARNING: VM Location Requirement**

**READ THIS BEFORE DOWNLOADING!**

### **VMs MUST be placed in:**
```
C:\Users\<YourUsername>\Documents\Virtual Machines\
```

### **Create folders BEFORE downloading:**
```powershell
# Create all VM folders first
$vmPath = "$env:USERPROFILE\Documents\Virtual Machines"
New-Item "$vmPath\Kali-Linux-2025" -ItemType Directory -Force
New-Item "$vmPath\Metasploitable2" -ItemType Directory -Force
New-Item "$vmPath\OPNsense" -ItemType Directory -Force
New-Item "$vmPath\Ubuntu-LogServer" -ItemType Directory -Force
```

### **Why this is critical:**
- ✅ VMware scans this directory for VMs
- ✅ GNS3 ONLY detects VMs in this location
- ❌ VMs in Downloads folder **won't appear in GNS3**!

**This prevents the #1 most common setup problem!**

**📖 See:** `COMMON_ISSUES_AND_SOLUTIONS.md` Issue #1

---

## 📥 Required VMs for Security Lab

You need to download **4 virtual machines** for the complete lab:

| VM | Size | Purpose | Priority |
|----|------|---------|----------|
| **Kali Linux** | ~3 GB | Attacker machine | 🔴 Required |
| **OPNsense** | ~500 MB | Firewall | 🔴 Required |
| **Metasploitable 2** | ~800 MB | Victim machine | 🔴 Required |
| **Ubuntu Server 22.04** | ~1.5 GB | Log server & dashboard | 🔴 Required |

**Total Download:** ~6 GB  
**Estimated Time:** 30-60 minutes (depends on internet speed)

---

## 🚀 Download Instructions

### 1️⃣ Kali Linux (~3 GB) - Attacker

**What it is:** Penetration testing Linux distribution with hundreds of security tools

**Download Options:**

#### Option A: Pre-built VMware Image (RECOMMENDED) ⭐
- **Link:** https://www.kali.org/get-kali/#kali-virtual-machines
- **File:** Look for "VMware" version
- **Download:** `kali-linux-2024.x-vmware-amd64.7z` or `.zip`
- **Format:** Pre-configured VMware VM (extract and import)

#### Option B: ISO Installer
- **Link:** https://www.kali.org/get-kali/#kali-installer-images
- **File:** `kali-linux-2024.x-installer-amd64.iso`
- **Note:** Requires manual VM creation and installation (~30 min extra)

**✅ Recommended:** Option A (Pre-built VMware)

**After Download:**
- Extract the .7z or .zip file
- Location: `C:\Users\<YourUsername>\Documents\Virtual Machines\Kali_Linux\`
- Size after extraction: ~8-10 GB

---

### 2️⃣ OPNsense (~500 MB) - Firewall

**What it is:** Open-source firewall/router with advanced features

**Download:**
- **Link:** https://opnsense.org/download/
- **Choose:**
  - Architecture: `amd64`
  - Image type: `vga` (standard)
  - Mirror: Choose closest to your location
- **File:** `OPNsense-XX.X-dvd-amd64.iso`

**After Download:**
- Keep as ISO file
- You'll create a new VM in VMware and install from this ISO
- Installation takes ~10 minutes
- Final size: ~8 GB

---

### 3️⃣ Metasploitable 2 (~800 MB) - Victim

**What it is:** Intentionally vulnerable Linux VM for testing

**Download:**
- **Link:** https://sourceforge.net/projects/metasploitable/files/Metasploitable2/
- **File:** `metasploitable-linux-2.0.0.zip`
- **Direct Link:** https://sourceforge.net/projects/metasploitable/files/Metasploitable2/metasploitable-linux-2.0.0.zip/download

**After Download:**
- Extract the ZIP file
- Contains: VMware VM files (.vmx, .vmdk)
- Location: `C:\Users\<YourUsername>\Documents\Virtual Machines\Metasploitable2\`
- Pre-configured, ready to import

---

### 4️⃣ Ubuntu Server 22.04 (~1.5 GB) - Log Server

**What it is:** Server OS for hosting the monitoring dashboard

**Download Options:**

#### Option A: ISO Installer (RECOMMENDED) ⭐
- **Link:** https://ubuntu.com/download/server
- **File:** `ubuntu-22.04.x-live-server-amd64.iso`
- **Note:** Clean installation, you'll configure it

#### Option B: Pre-built Cloud Image
- **Link:** https://cloud-images.ubuntu.com/jammy/current/
- **File:** `jammy-server-cloudimg-amd64.ova`
- **Note:** Requires cloud-init configuration

**✅ Recommended:** Option A (ISO - easier for beginners)

**After Download:**
- Keep as ISO file
- Create new VM in VMware
- Install Ubuntu Server (~15 minutes)
- Enable SSH during installation
- Final size: ~10-15 GB

---

## 📋 Download Checklist

### Before You Start
- [x] System has 302 GB free space ✅
- [x] Internet connection active ✅
- [x] Download folder ready ✅

### Downloads
- [ ] **Kali Linux** - VMware image downloaded
  - [ ] File extracted
  - [ ] Located in Virtual Machines folder
  
- [ ] **OPNsense** - ISO downloaded
  - [ ] Verified file size (~500 MB)
  
- [ ] **Metasploitable 2** - ZIP downloaded
  - [ ] File extracted
  - [ ] Located in Virtual Machines folder
  
- [ ] **Ubuntu Server** - ISO downloaded
  - [ ] Verified file size (~1.5 GB)

### Post-Download
- [ ] All files verified (check file sizes)
- [ ] Extracted archives organized in folders
- [ ] ISOs moved to accessible location
- [ ] Ready for import to GNS3

---

## 🗂️ Recommended Folder Structure

Create this organization:

```
C:\Users\<YourUsername>\Documents\Virtual Machines\
├─ Kali_Linux\
│  ├─ Kali-Linux-x64.vmx
│  ├─ Kali-Linux-x64.vmdk
│  └─ ...
│
├─ OPNsense\
│  └─ OPNsense-XX.X-dvd-amd64.iso
│
├─ Metasploitable2\
│  ├─ Metasploitable.vmx
│  ├─ Metasploitable.vmdk
│  └─ ...
│
├─ Ubuntu_LogServer\
│  └─ ubuntu-22.04.x-live-server-amd64.iso
│
└─ GNS3 GENERICA\  ← Already have this! ✅
   └─ ...
```

---

## 🔍 File Size Verification

After download, verify file sizes:

| VM | File | Expected Size |
|----|------|---------------|
| Kali | `.7z` or `.zip` | 2.5-3.5 GB |
| OPNsense | `.iso` | 400-600 MB |
| Metasploitable | `.zip` | 700-900 MB |
| Ubuntu | `.iso` | 1.4-1.8 GB |

**If sizes are very different, the download may be corrupted.**

---

## ⚡ Quick Download Commands

### Using PowerShell (Alternative)

```powershell
# Create download directory
New-Item -Path "C:\Users\<YourUsername>\Downloads\GNS3_VMs" -ItemType Directory -Force

# Navigate to directory
cd "C:\Users\<YourUsername>\Downloads\GNS3_VMs"

# Download Metasploitable (direct link works)
Start-BitsTransfer -Source "https://sourceforge.net/projects/metasploitable/files/Metasploitable2/metasploitable-linux-2.0.0.zip/download" -Destination "metasploitable-2.zip"

# Note: For others, browser download is easier due to website navigation
```

---

## 🌐 Direct Download Links (Click to Open)

I'll open these links for you:

1. **Kali Linux:** https://www.kali.org/get-kali/#kali-virtual-machines
2. **OPNsense:** https://opnsense.org/download/
3. **Metasploitable 2:** https://sourceforge.net/projects/metasploitable/files/Metasploitable2/
4. **Ubuntu Server:** https://ubuntu.com/download/server

---

## 💡 Download Tips

### Tip 1: Use a Download Manager
For large files, consider using:
- Free Download Manager
- Internet Download Manager (IDM)
- Browser's built-in download manager

### Tip 2: Download in Order
Suggested order (by size, small to large):
1. OPNsense (500 MB) - Quick!
2. Metasploitable (800 MB) - Quick!
3. Ubuntu (1.5 GB) - Medium
4. Kali (3 GB) - Largest

### Tip 3: Verify Downloads
Always check:
- File size matches expected
- No browser error pages saved as files
- Archives can be extracted without errors

### Tip 4: Keep ISOs
Don't delete ISO files after installation:
- Useful for reinstalls
- Can create multiple VMs
- Backup for future labs

---

## 🔐 Security Verification (Optional but Recommended)

### Verify SHA256 Checksums

For enhanced security, verify file integrity:

**Kali Linux:**
- Checksums available at: https://www.kali.org/get-kali/#kali-virtual-machines
- Use: `Get-FileHash -Algorithm SHA256 "path\to\file"`

**Ubuntu:**
- Checksums at: https://ubuntu.com/download/server
- Compare with official SHA256

**OPNsense:**
- Checksums on download page

**Metasploitable:**
- Community-verified, low risk

---

## ⏱️ Download Time Estimates

### Based on Internet Speed

| Speed | Total Time (~6 GB) |
|-------|-------------------|
| 10 Mbps | ~1.5 hours |
| 25 Mbps | ~35 minutes |
| 50 Mbps | ~18 minutes |
| 100 Mbps | ~9 minutes |
| 500 Mbps | ~2 minutes |

**Your actual speed:** Test at https://fast.com/

---

## 📦 What to Do While Downloading

While files download (30-60 minutes), you can:

1. ✅ **Read the documentation**
   - `SETUP_ON_NEW_PC.md`
   - `docs/QUICKSTART_ATTACK_LAB.md`
   - `docs/GNS3_LAB_SETUP_CHECKLIST.md`

2. ✅ **Install GNS3 Application**
   - Download from: https://gns3.com/software/download
   - Install while VMs download
   - Configure to use your "GNS3 GENERICA" VM

3. ✅ **Organize folders**
   - Create VM directories
   - Prepare extraction locations

4. ✅ **Take a break!**
   - Get coffee ☕
   - Read GNS3 documentation
   - Watch GNS3 tutorials on YouTube

---

## 🚨 Common Download Issues

### Issue: Download Keeps Failing
**Solution:**
- Use download manager with resume support
- Try different mirror (for OPNsense)
- Check internet connection stability
- Disable VPN if active

### Issue: File Size is Wrong
**Solution:**
- Re-download the file
- Check if browser saved error page
- Verify download completed (check browser)
- Try different browser

### Issue: Can't Extract Archive
**Solution:**
- Install 7-Zip: https://www.7-zip.org/
- Right-click file → 7-Zip → Extract
- Ensure enough disk space for extraction

### Issue: Slow Download Speed
**Solution:**
- Close other applications using internet
- Pause other downloads
- Try different time of day
- Use wired connection instead of WiFi

---

## ✅ Post-Download Verification

After all downloads complete:

```powershell
# Check downloaded files
Get-ChildItem "C:\Users\<YourUsername>\Downloads\GNS3_VMs" | 
    Select-Object Name, @{N='Size(MB)';E={[math]::Round($_.Length/1MB,2)}} |
    Format-Table -AutoSize
```

Expected output:
```
Name                              Size(MB)
----                              --------
kali-linux-2024.x-vmware.7z       2800-3500
OPNsense-XX.X-dvd-amd64.iso       400-600
metasploitable-linux-2.0.0.zip    700-900
ubuntu-22.04.x-live-server.iso    1400-1800
```

---

## 🎯 Next Steps After Download

Once all VMs are downloaded:

1. **Extract archives** (Kali, Metasploitable)
2. **Organize into folders** (see structure above)
3. **Verify all files present**
4. **Follow setup guide:**
   ```
   C:\Users\<YourUsername>\Documents\gns3securitylab\SETUP_ON_NEW_PC.md
   ```
5. **Import VMs to GNS3**
6. **Build your lab topology**
7. **Start attacking!** 🎯

---

## 📞 Need Help?

If you encounter issues:
- Check the troubleshooting section above
- Verify internet connection
- Try alternative download mirrors
- Check antivirus isn't blocking downloads

---

**🎉 Ready to download? Let's get started!**

*This guide will track your progress through the download process.*

---

*Last Updated: November 10, 2025*  
*Status: Ready to begin downloads*


