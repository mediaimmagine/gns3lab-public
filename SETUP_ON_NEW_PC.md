# Setting Up GNS3 Security Lab on Your New PC

> **Quick guide for setting up this lab on your new PC with VMware/KVM already enabled**

---

## ⚠️ **CRITICAL: Read Before Starting!**

### **Rule #1: VM Location** 🔥 **MOST IMPORTANT!**

**All VMs MUST be in:**
```
C:\Users\<YourUsername>\Documents\Virtual Machines\
```

**DO NOT:**
- ❌ Download to Downloads folder
- ❌ Extract to Desktop
- ❌ Use any other location

**WHY:** GNS3 only scans the Virtual Machines directory!

**This is the #1 cause of "VMs don't appear in GNS3" problems!**

**📖 Full explanation:** `COMMON_ISSUES_AND_SOLUTIONS.md`

---

## ✅ Prerequisites Already Done

On your new PC, you already have:
- ✅ VMware Workstation installed
- ✅ KVM/VT-x enabled in BIOS
- ✅ Virtualization ready to go

---

## 📥 Step 1: Clone This Repository

Open a terminal on your new PC and run:

```bash
# Clone the repository
git clone https://github.com/YOUR_USERNAME/GNS3-Security-Lab.git

# Navigate to the project directory
cd GNS3-Security-Lab

# Check what you have
ls -la
```

You should see:
```
GNS3-Security-Lab/
├── README.md              # Main documentation
├── dashboard/             # Web monitoring dashboard
├── scripts/               # Setup automation
├── docs/                  # Complete guides
└── configs/               # Configuration examples
```

---

## 📚 Step 2: Read the Documentation

**Start with the Quick Start guide:**

```bash
# On Linux/Mac
cat docs/QUICKSTART_ATTACK_LAB.md

# On Windows
type docs\QUICKSTART_ATTACK_LAB.md
```

This guide walks you through the complete 3-hour setup process.

**Or use the interactive checklist:**

```bash
cat docs/GNS3_LAB_SETUP_CHECKLIST.md
```

Print this and check off items as you complete them!

---

## 💾 Step 3: Download Required VMs

Download these VM images (while you read the docs):

| VM | Size | Download Link | Purpose |
|----|------|---------------|---------|
| **Kali Linux** | ~3 GB | https://www.kali.org/get-kali/ | Attacker |
| **OPNsense** | ~500 MB | https://opnsense.org/download/ | Firewall |
| **Metasploitable 2** | ~800 MB | https://sourceforge.net/projects/metasploitable/ | Victim |
| **Ubuntu Server 22.04** | ~1.5 GB | https://ubuntu.com/download/server | Log Server |

**Download tips:**
- Choose VMware/VirtualBox compatible versions
- Verify checksums after download
- Extract to a dedicated folder (e.g., `~/GNS3_VMs/`)

**Total download size**: ~6 GB  
**Estimated download time**: 20-60 minutes (depending on internet speed)

---

## 🖥️ Step 4: Install GNS3

```bash
# On Windows: Download installer from https://gns3.com/software/download
# Run: GNS3-x.x.x-all-in-one.exe

# On Linux (Ubuntu/Debian):
sudo add-apt-repository ppa:gns3/ppa
sudo apt update
sudo apt install gns3-gui gns3-server

# Configure GNS3 to use VMware
# Edit → Preferences → VMware → Configure
```

**GNS3 Configuration:**
- Select VMware as virtualization engine
- Allocate 4GB RAM to GNS3 VM
- Allocate 2 CPU cores
- Enable hardware acceleration

---

## 🔧 Step 5: Import VMs to GNS3

### 5.1 Create VMs in VMware First

For each downloaded VM:

```
1. Open VMware Workstation
2. File → New Virtual Machine
3. Select "I will install operating system later"
4. Choose Linux (appropriate version)
5. Set RAM and CPU (see table below)
6. Use existing disk (select downloaded .vmdk)
7. Finish
```

**VM Specifications:**

| VM | RAM | CPU | Network Adapters |
|----|-----|-----|------------------|
| Kali | 2 GB | 2 cores | 1 |
| OPNsense | 2 GB | 2 cores | **3** (important!) |
| Metasploitable | 512 MB | 1 core | 1 |
| Ubuntu | 2 GB | 2 cores | 1 |

### 5.2 Add VMs to GNS3

```
1. Open GNS3
2. Edit → Preferences → VMware VMs → New
3. Select: "Run this VMware VM on my local computer"
4. Browse and select each VM
5. Configure network adapters:
   - Kali: 1 adapter
   - OPNsense: 3 adapters (em0, em1, em2)
   - Metasploitable: 1 adapter
   - Ubuntu: 1 adapter
6. Click OK
```

**Verify:**
- All 4 VMs appear in GNS3 left sidebar
- Under "End Devices" section
- Ready to drag into workspace

---

## 🏗️ Step 6: Build the Lab

### Quick Build Process

1. **Create new project**: File → New Blank Project → Name: `Security_Lab`

2. **Add devices to workspace:**
   - Drag 3x Ethernet Switch
   - Drag all 4 VMs

3. **Make connections:**
   ```
   Attack Network (Switch1):
   - Kali eth0 → Switch1
   - OPNsense em0 → Switch1
   
   Protected Network (Switch2):
   - Metasploitable eth0 → Switch2
   - OPNsense em1 → Switch2
   
   Management Network (Switch3):
   - Ubuntu eth0 → Switch3
   - OPNsense em2 → Switch3
   ```

4. **Start all VMs**: Right-click each → Start

---

## 🌐 Step 7: Configure Networks

Follow the detailed instructions in `docs/QUICKSTART_ATTACK_LAB.md` for:

- Setting static IPs on each VM
- Configuring OPNsense interfaces
- Setting up routing
- Testing connectivity

**Quick reference - Target IPs:**
- Kali: `192.168.1.10`
- OPNsense WAN: `192.168.1.1`
- OPNsense LAN: `192.168.2.1`
- OPNsense OPT1: `192.168.50.20`
- Metasploitable: `192.168.2.100`
- Ubuntu: `192.168.50.10`

---

## 📊 Step 8: Deploy Dashboard

On the Ubuntu log server:

```bash
# 1. Transfer setup script from this repo
# Copy: scripts/setup_log_server.sh to Ubuntu

# 2. Transfer dashboard files
# Copy: dashboard/realtime_log_dashboard.py
# Copy: dashboard/templates/dashboard.html

# 3. Run automated setup
sudo bash setup_log_server.sh

# Wait ~10 minutes for installation

# 4. Verify services
sudo systemctl status firewall-dashboard
sudo systemctl status rsyslog

# 5. Access dashboard
# Open browser: http://192.168.50.10:5000
```

---

## 🎯 Step 9: Configure OPNsense

Access OPNsense web interface:

```
URL: https://192.168.50.20
User: root
Password: (set during installation)
```

**Configure syslog:**
1. System → Settings → Logging / Targets
2. Add remote syslog server:
   - IP: `192.168.50.10`
   - Port: `514`
   - Protocol: UDP
   - Enable all log types

**Configure firewall rules:**
1. Firewall → Rules → WAN
2. Add rules (with logging enabled):
   - Block SSH (port 22) - LOG
   - Block Telnet (port 23) - LOG
   - Allow ICMP - LOG
   - Allow HTTP (port 80) - LOG

3. Firewall → Settings → Advanced
   - ✅ Enable: Log packets matched by default pass rules
   - ✅ Enable: Log packets blocked by default block rules

---

## ✅ Step 10: Test Everything

### Test 1: Connectivity
```bash
# From Kali
ping 192.168.2.100
# Should work (through firewall)
```

### Test 2: Dashboard
```bash
# Open browser
http://192.168.50.10:5000
# Should show live dashboard
```

### Test 3: Port Scan
```bash
# From Kali
nmap -p 1-100 192.168.2.100
# Watch logs appear in dashboard
```

### Test 4: Attack Detection
```bash
# From Kali
nmap -sS -p- 192.168.2.100
# Dashboard should detect port scan
```

---

## 🎉 Success Criteria

Your lab is fully working when:

- ✅ Dashboard loads at http://192.168.50.10:5000
- ✅ Kali can ping Metasploitable
- ✅ Logs appear in real-time during attacks
- ✅ Statistics update automatically
- ✅ Port scans are detected
- ✅ Color coding works (red/green)
- ✅ Top attackers display
- ✅ All VMs communicate correctly

---

## 📖 Detailed Documentation

For complete step-by-step instructions, see:

1. **[QUICKSTART_ATTACK_LAB.md](docs/QUICKSTART_ATTACK_LAB.md)**
   - 3-hour complete setup guide
   - All commands included

2. **[GNS3_LAB_SETUP_CHECKLIST.md](docs/GNS3_LAB_SETUP_CHECKLIST.md)**
   - Interactive checklist
   - Track your progress

3. **[README.md](README.md)**
   - Complete project overview
   - Troubleshooting guide
   - Attack scenarios

---

## ⏱️ Expected Timeline

| Task | Duration |
|------|----------|
| Clone repository | 5 min |
| Download VMs | 30-60 min |
| Install GNS3 | 15 min |
| Import VMs | 30 min |
| Build topology | 30 min |
| Configure networks | 45 min |
| Deploy dashboard | 30 min |
| Test & verify | 30 min |
| **TOTAL** | **3-4 hours** |

---

## 🚨 Common Issues

### Issue: VMware not detected by GNS3
**Solution:** 
```bash
# Make sure VMware is running
# GNS3 → Edit → Preferences → VMware
# Browse to VMware installation path
```

### Issue: VMs won't start
**Solution:**
```bash
# Check virtualization is enabled
# In BIOS: VT-x/AMD-V = Enabled
# You already have this on your new PC ✅
```

### Issue: No network connectivity
**Solution:**
```bash
# Check cables in GNS3 topology
# Verify IP configurations
# Test with: ip addr show
# Check routing: ip route show
```

---

## 💡 Tips for Success

1. **Follow the order**: Don't skip steps
2. **Read documentation**: Check guides in `docs/`
3. **Test as you go**: Verify each phase works
4. **Take snapshots**: Save VM states before changes
5. **Keep notes**: Document any issues you encounter
6. **Ask for help**: Open GitHub issue if stuck

---

## 🎬 Next Steps After Setup

Once your lab is working:

1. **Run attack scenarios** (see README.md)
2. **Try all demo scripts**
3. **Customize firewall rules**
4. **Add more complexity** (IDS/IPS, honeypots, etc.)
5. **Share your experience** (contribute back!)

---

## 📞 Need Help?

- **Documentation**: Check `docs/` folder
- **Troubleshooting**: See README.md troubleshooting section
- **Issues**: Open a GitHub issue
- **Community**: GNS3 forums

---

## 🎓 Learning Resources

While setting up, these resources might help:

- **GNS3 Docs**: https://docs.gns3.com/
- **OPNsense Docs**: https://docs.opnsense.org/
- **Kali Docs**: https://www.kali.org/docs/
- **Metasploit**: https://docs.rapid7.com/metasploit/

---

**Ready to start? Begin with [Step 1](#-step-1-clone-this-repository)!**

**Questions? Check the [README.md](README.md) or open an issue!**

---

*Good luck with your new lab setup! 🚀🛡️*

*Last Updated: November 10, 2025*

