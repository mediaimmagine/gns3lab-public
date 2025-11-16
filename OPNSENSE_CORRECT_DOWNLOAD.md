# OPNsense - Correct Download Instructions

**URL:** https://opnsense.org/download/

---

## ⚠️ IMPORTANT - Select the RIGHT Image Type!

### ❌ **WRONG (What you downloaded):**
```
Image Type: vga
File: OPNsense-25.7-vga-amd64.img.bz2
Format: Disk image (for physical hardware)
```

### ✅ **CORRECT (What you need):**
```
Image Type: dvd
File: OPNsense-25.7-dvd-amd64.iso
Format: ISO installer (for VMware/VirtualBox)
```

---

## 🎯 **EXACT Steps - What to Select**

On the OPNsense download page, you'll see dropdown menus:

### **Step 1: Architecture**
```
┌─────────────────────┐
│ Architecture:       │
│ ┌─────────────────┐ │
│ │ amd64          ▼│ │  ← SELECT THIS (64-bit)
│ └─────────────────┘ │
└─────────────────────┘
```
✅ **Select:** `amd64`

### **Step 2: Image Type** ⭐ **MOST IMPORTANT!**
```
┌─────────────────────┐
│ Image Type:         │
│ ┌─────────────────┐ │
│ │ dvd            ▼│ │  ← SELECT THIS (NOT vga!)
│ └─────────────────┘ │
└─────────────────────┘

Options you'll see:
├─ dvd     ← ✅ SELECT THIS! (ISO installer)
├─ vga     ← ❌ NO! (disk image, what you downloaded)
├─ nano    ← ❌ NO! (embedded systems)
└─ serial  ← ❌ NO! (serial console)
```
✅ **Select:** `dvd` (DVD ISO installer)

### **Step 3: Mirror**
```
┌─────────────────────┐
│ Mirror:             │
│ ┌─────────────────┐ │
│ │ Any mirror     ▼│ │  ← Choose closest to you
│ └─────────────────┘ │
└─────────────────────┘
```
✅ **Select:** Any mirror (choose one close to your location)

### **Step 4: Click Download**
```
┌──────────────────┐
│   📥 Download    │  ← CLICK HERE!
└──────────────────┘
```

---

## ✅ **What You Should See Downloading**

**Correct file:**
```
Name:   OPNsense-25.7-dvd-amd64.iso
Format: .iso (NOT .img or .bz2!)
Size:   600-700 MB
```

**File name breakdown:**
- `OPNsense` - Product name ✅
- `25.7` - Version number ✅
- `dvd` - **Image type (IMPORTANT!)** ✅
- `amd64` - 64-bit architecture ✅
- `.iso` - **ISO format (IMPORTANT!)** ✅

---

## 📊 **Comparison - What's the Difference?**

### DVD ISO (Correct for VMware)
```
✅ OPNsense-25.7-dvd-amd64.iso
   ├─ Format: ISO image
   ├─ Size: ~600-700 MB
   ├─ Use: Boot in VMware, install to virtual disk
   ├─ Setup: Easy - mount ISO, install like normal OS
   └─ Recommended: YES for GNS3/VMware labs
```

### VGA Image (What you downloaded - for hardware)
```
❌ OPNsense-25.7-vga-amd64.img.bz2
   ├─ Format: Compressed disk image
   ├─ Size: ~490 MB
   ├─ Use: Write directly to physical disk/USB
   ├─ Setup: Complex - needs decompression & conversion
   └─ Recommended: NO for virtual machines
```

---

## 🗑️ **Delete the Wrong File (Optional)**

After downloading the correct `.iso` file, you can delete the `.img.bz2` file:

```powershell
# Delete the wrong file
Remove-Item "C:\Users\<YourUsername>\Downloads\OPNsense-25.7-vga-amd64.img.bz2"
```

Or manually:
1. Go to Downloads folder
2. Find `OPNsense-25.7-vga-amd64.img.bz2`
3. Delete it (you don't need it)

---

## ✅ **After Downloading Correct File**

Once you have the `.iso` file:

1. ✅ Verify it's `.iso` format (not `.img.bz2`)
2. ✅ Check size is ~600-700 MB
3. ✅ Move to organized folder:
   ```
   C:\Users\<YourUsername>\Downloads\GNS3_Lab_VMs\
   ```
4. ✅ Keep it as-is (don't extract - ISO is ready to use!)

---

## 📝 **Quick Checklist**

Download the CORRECT OPNsense file:
- [ ] Go to: https://opnsense.org/download/
- [ ] Architecture: `amd64` ✅
- [ ] Image Type: **`dvd`** ← **IMPORTANT!**
- [ ] Mirror: Any close to you
- [ ] Click Download
- [ ] Verify file name ends in `.iso`
- [ ] Verify size is ~600-700 MB
- [ ] Move to `GNS3_Lab_VMs` folder

---

## 🎯 **Visual Guide - What to Look For**

**On the download page, look for:**
```
┌──────────────────────────────────────┐
│ Download OPNsense                    │
├──────────────────────────────────────┤
│                                      │
│ Architecture: [amd64           ▼]   │
│                                      │
│ Image type:   [dvd             ▼]   │  ← Must say "dvd"!
│                                      │
│ Mirror:       [Select mirror...▼]   │
│                                      │
│         [  📥 Download  ]            │
│                                      │
└──────────────────────────────────────┘
```

**Make absolutely sure "Image type" shows "dvd"!**

---

## 💡 **Why This Matters**

### With DVD ISO (Correct):
```
1. Mount ISO in VMware ✅
2. Boot VM from ISO ✅
3. Install OPNsense to virtual disk ✅
4. Remove ISO, reboot ✅
5. Configure firewall ✅

Total time: ~15 minutes
Difficulty: Easy
```

### With VGA Image (Wrong):
```
1. Decompress .bz2 file ❌
2. Convert .img to VMware format ❌
3. Create VM manually ❌
4. Attach converted disk ❌
5. Hope it works ❌

Total time: ~1-2 hours
Difficulty: Advanced
```

**Save yourself hours of headache - download the DVD ISO!**

---

## 🚨 **Common Mistakes**

❌ **Mistake 1:** Selecting "vga" instead of "dvd"
✅ **Fix:** Must select "dvd" from Image Type dropdown

❌ **Mistake 2:** Downloading .img or .img.bz2 file
✅ **Fix:** Must download .iso file

❌ **Mistake 3:** Wrong architecture (i386)
✅ **Fix:** Must select "amd64" (64-bit)

---

## 📞 **How to Know You Have the Right File**

**Check these 3 things:**

1. ✅ **File name contains "dvd"**
   - Good: `OPNsense-25.7-dvd-amd64.iso`
   - Bad: `OPNsense-25.7-vga-amd64.img.bz2`

2. ✅ **File extension is .iso**
   - Good: `.iso`
   - Bad: `.img`, `.img.bz2`, `.bz2`

3. ✅ **File size is 600-700 MB**
   - Good: ~650 MB
   - Bad: ~490 MB (compressed image)

**If all 3 match, you have the RIGHT file!**

---

## ⏭️ **After Downloading Correct File**

You'll have:
```
✅ Kali Linux - kali-linux-2025.3-vmware-amd64.7z (3.41 GB)
✅ OPNsense - OPNsense-25.7-dvd-amd64.iso (~650 MB)
⏳ Metasploitable 2 - Still needed
⏳ Ubuntu Server - Still needed
```

**Progress: 2 of 4 VMs (50%)**

---

**🎯 Remember: Download the DVD ISO, not the VGA image!**

*Image type: dvd*  
*File format: .iso*  
*Size: ~600-700 MB*

---

*Created: November 10, 2025*  
*For: GNS3 Security Lab Setup*


