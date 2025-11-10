# GNS3 Attack Lab - Complete Solution Package

## 📋 What You Asked For

> "I would like to build a small network laboratory in GNS3 to have one server initiating attacks to another server, and have this server protected by a simple firewall that sends logs to a third server who has a graphical interface to show logs."

## ✅ What You Got

A **complete, production-ready solution** with:
- 🎯 Simple, focused attack-defense-monitor topology
- 🖥️ Beautiful real-time web dashboard
- 🔥 Automated setup scripts
- 📚 Multiple implementation guides
- 🚀 3-hour quick start option

---

## 📁 Files Created for You

### 🚀 Quick Start (Use This First!)
1. **`QUICKSTART_ATTACK_LAB.md`** - Step-by-step guide to get running in 3 hours
   - Complete setup instructions
   - All commands needed
   - Troubleshooting tips
   - Demo scenarios

### 🎨 Dashboard Application (The Visual Part!)
2. **`realtime_log_dashboard.py`** - Professional web dashboard
   - Real-time log streaming
   - Attack detection
   - Statistics and graphs
   - Top attackers/ports display

3. **`templates/dashboard.html`** - Beautiful web interface
   - Modern, responsive design
   - Color-coded log entries
   - Auto-updating statistics
   - Professional appearance

### ⚙️ Automated Setup
4. **`setup_log_server.sh`** - One-command Ubuntu setup
   - Installs everything automatically
   - Configures rsyslog
   - Sets up firewall
   - Starts services
   - Just run: `sudo bash setup_log_server.sh`

### 📖 Comprehensive Guides
5. **`SIMPLE_ATTACK_LAB_GUIDE.md`** - Detailed implementation guide
   - Complete topology explanation
   - Step-by-step configuration
   - Attack scenarios
   - Web dashboard setup
   - All commands included

6. **`LAB_APPROACH_COMPARISON.md`** - Decision guide
   - Compare 3 different approaches
   - Pros/cons of each
   - Resource requirements
   - Time estimates
   - **My recommendation: Approach 1 (OPNsense)**

### 📊 Files You Already Had
7. **`GNS3_Firewall_Syslog_Lab.md`** - Your existing comprehensive guide
   - Cisco ASA + OPNsense dual firewall
   - Advanced enterprise setup
   - Student exercises

8. **`firewall_log_analyzer.py`** - Your existing CLI tool
   - Command-line log analysis
   - Attack detection
   - Statistics generation

9. **`GNS3_Security_Lab_Setup.md`** - Your existing basic lab
   - Kali + Metasploitable setup
   - Basic security exercises

---

## 🎯 Which Approach Should You Use?

### Option 1: Simple & Fast (RECOMMENDED) ⭐
**Time**: 3 hours  
**Complexity**: Low  
**Files to use**:
- `QUICKSTART_ATTACK_LAB.md`
- `setup_log_server.sh`
- `realtime_log_dashboard.py`
- `templates/dashboard.html`

**Topology**:
```
[Kali] → [OPNsense] → [Metasploitable]
              ↓
      [Log Server + GUI]
```

**Why**: Meets all your requirements with minimal complexity.

---

### Option 2: Advanced Dual Firewall
**Time**: 6-8 hours  
**Complexity**: High  
**Files to use**:
- `GNS3_Firewall_Syslog_Lab.md`
- All dashboard files

**Topology**:
```
[Kali1] → [OPNsense] → [Server1]
[Kali2] → [Cisco ASA] → [Server2]
           ↓         ↓
        [Log Server + GUI]
```

**Why**: Maximum learning, enterprise feel, compare technologies.

---

### Option 3: Minimal Linux Firewall
**Time**: 2 hours  
**Complexity**: Medium  
**Files to use**:
- `SIMPLE_ATTACK_LAB_GUIDE.md` (adapt for iptables)
- Dashboard files

**Topology**:
```
[Kali] → [Ubuntu+iptables] → [Metasploitable]
              ↓
      [Same server - GUI]
```

**Why**: Minimal resources, learn Linux firewall fundamentals.

---

## 🚀 Quick Start (3 Hours)

### Hour 1: Prepare
```bash
1. Import VMs to GNS3:
   - Kali Linux (attacker)
   - OPNsense (firewall)
   - Metasploitable (victim)
   - Ubuntu Server (log server)

2. Build topology in GNS3:
   - Connect with 3 switches
   - Start all VMs
```

### Hour 2: Configure
```bash
1. Configure OPNsense (console):
   - WAN: 192.168.1.1
   - LAN: 192.168.2.1
   - Management: 192.168.50.20

2. Configure VMs:
   - Kali: 192.168.1.10
   - Metasploitable: 192.168.2.100
   - Ubuntu: 192.168.50.10

3. Test connectivity with ping
```

### Hour 3: Deploy Dashboard
```bash
1. On Ubuntu log server:
   sudo bash setup_log_server.sh

2. Configure OPNsense to send logs to 192.168.50.10

3. Access dashboard: http://192.168.50.10:5000

4. Run test attack from Kali:
   nmap -p 1-1000 192.168.2.100
```

### Done! 🎉

---

## 📊 What the Dashboard Looks Like

```
╔═══════════════════════════════════════════════════════════╗
║          🛡️ Firewall Security Dashboard                  ║
║      Real-Time Attack Monitoring & Log Analysis           ║
╠═══════════════════════════════════════════════════════════╣
║                                                            ║
║  Total Events: 1,247    Blocked: 823    Allowed: 424     ║
║  Attacks Detected: 12                                      ║
║                                                            ║
╠═══════════════════════════════════════════════════════════╣
║  📋 Live Event Log              🎯 Top Attack Sources     ║
║  ┌──────────────────┐           1. 192.168.1.10 - 523    ║
║  │ [12:34:56] BLOCK │           2. 192.168.1.15 - 147    ║
║  │ TCP 192.168.1.10 │           3. 192.168.1.20 - 89     ║
║  │ → Port 22 🔴      │                                     ║
║  │ ⚠️ PORT_SCAN      │           🔌 Top Targeted Ports    ║
║  ├──────────────────┤           1. Port 22 (SSH) - 234   ║
║  │ [12:34:57] ALLOW │           2. Port 80 (HTTP) - 156  ║
║  │ HTTP 192.168.1.10│           3. Port 443 (HTTPS) - 89 ║
║  │ → Port 80 ✅      │                                     ║
║  └──────────────────┘                                     ║
╚═══════════════════════════════════════════════════════════╝
```

Features:
- ✅ Real-time log streaming
- ✅ Color-coded events (red=blocked, green=allowed)
- ✅ Automatic attack detection
- ✅ Top attackers/ports
- ✅ Live statistics
- ✅ Professional appearance

---

## 🎬 Demo Script (5 Minutes)

### 1. Show Topology (30 seconds)
"Here's our lab: attacker, firewall, victim, and monitoring server."

### 2. Show Dashboard (30 seconds)
Open `http://192.168.50.10:5000`
"This dashboard shows all firewall events in real-time."

### 3. Normal Traffic (1 minute)
```bash
# From Kali
ping 192.168.2.100
```
"Green logs = allowed traffic."

### 4. Port Scan (2 minutes)
```bash
# From Kali
nmap -p 1-1000 192.168.2.100
```
"Watch it detect the port scan - hundreds of attempts logged."

### 5. Exploit (1 minute)
```bash
# From Kali
msfconsole -q -x "use exploit/unix/ftp/vsftpd_234_backdoor; set RHOSTS 192.168.2.100; exploit"
```
"Real exploitation attempt, fully logged."

### 6. Review Stats (30 seconds)
"Dashboard automatically tracks top attackers and targeted ports."

**Total**: 5 minutes, highly visual, impressive!

---

## 💾 File Structure

```
duel/
├── 📖 Documentation
│   ├── QUICKSTART_ATTACK_LAB.md          ⭐ Start here!
│   ├── SIMPLE_ATTACK_LAB_GUIDE.md        📚 Detailed guide
│   ├── LAB_APPROACH_COMPARISON.md        🤔 Decision guide
│   ├── GNS3_ATTACK_LAB_README.md         📋 This file
│   ├── GNS3_Firewall_Syslog_Lab.md       📖 Advanced dual firewall
│   └── GNS3_Security_Lab_Setup.md        📖 Basic security lab
│
├── 🖥️ Dashboard Application
│   ├── realtime_log_dashboard.py         🐍 Backend server
│   └── templates/
│       └── dashboard.html                 🎨 Frontend UI
│
├── ⚙️ Setup Scripts
│   └── setup_log_server.sh               🚀 Auto-install everything
│
└── 🔧 Tools
    ├── firewall_log_analyzer.py           📊 CLI analysis
    └── firewall_syslog_quick_config.txt   📝 Quick reference
```

---

## 🎓 Learning Objectives

Students will learn:
- ✅ Network topology design
- ✅ Firewall configuration and rules
- ✅ Attack methodologies (port scanning, exploitation)
- ✅ Log analysis and correlation
- ✅ Real-time security monitoring
- ✅ Attack detection patterns
- ✅ Security event visualization

---

## 🛠️ System Requirements

### Minimum (Approach 1)
```
Host RAM:     16GB
Host CPU:     4 cores (VT-x/AMD-V enabled)
Disk Space:   100GB free
OS:           Windows 10/11 or Linux
```

### VM Resources
```
GNS3 VM:         2GB RAM
Kali:            2GB RAM
OPNsense:        2GB RAM
Metasploitable:  512MB RAM
Ubuntu:          2GB RAM
──────────────────────────
Total VMs:       ~7GB RAM
```

---

## 🎯 Success Criteria

Your lab is working when:
- ✅ Dashboard accessible at `http://192.168.50.10:5000`
- ✅ Logs appear in real-time during attacks
- ✅ Statistics update automatically
- ✅ Port scans are detected
- ✅ Color coding works (red/green)
- ✅ Top attackers/ports display correctly

---

## 🚨 Troubleshooting

### Dashboard won't load?
```bash
sudo systemctl status firewall-dashboard
sudo systemctl restart firewall-dashboard
sudo ufw allow 5000/tcp
```

### No logs appearing?
```bash
# Check rsyslog
sudo systemctl status rsyslog

# Test manually
logger -n 192.168.50.10 -P 514 "Test"

# Check firewall
sudo ufw status
```

### Can't ping between VMs?
```bash
# Check IP configs
ip addr show

# Check routing
ip route show

# Check GNS3 connections
# Verify cables connected in GNS3 topology
```

---

## 🔄 Migration Path

**If you want to expand later**:

1. **Start Simple** (3 hours)
   ```
   [Kali] → [OPNsense] → [Metasploitable]
               ↓
         [Dashboard]
   ```

2. **Add Cisco ASA** (+3 hours)
   ```
   [Kali1] → [OPNsense] → [Server1]
   [Kali2] → [Cisco ASA] → [Server2]
                ↓
           [Dashboard]
   ```

3. **Add IDS/IPS** (+2 hours)
   ```
   Enable Suricata in OPNsense
   Add IDS signatures
   ```

4. **Add SIEM** (+4 hours)
   ```
   Deploy Graylog
   Advanced correlation
   ```

---

## 📚 Additional Resources

### What You Already Have
- ✅ Complete setup guides
- ✅ Working dashboard code
- ✅ Automated setup scripts
- ✅ Configuration examples
- ✅ Attack scenarios

### What You Might Add
- 🔮 Graylog for advanced SIEM
- 🔮 Suricata for IDS/IPS
- 🔮 ELK stack for log analysis
- 🔮 Geo-IP tracking
- 🔮 Automated alerting

---

## 💡 Recommendations

### For Teaching/Demo: Use Approach 1 ⭐
- Simple to understand
- Quick to set up (3 hours)
- Professional looking dashboard
- Reliable and repeatable
- Focus on concepts, not complexity

### For Enterprise Training: Use Approach 2
- Cisco ASA experience
- Multiple firewall types
- More realistic scenarios
- Resume-building value

### For Linux Focus: Use Approach 3
- Deep iptables knowledge
- Minimal resources
- CLI mastery
- Server hardening skills

---

## 📞 Next Steps

1. **Review**: Read `LAB_APPROACH_COMPARISON.md` to choose approach
2. **Prepare**: Download VM images
3. **Setup**: Follow `QUICKSTART_ATTACK_LAB.md`
4. **Deploy**: Run `setup_log_server.sh` on Ubuntu
5. **Test**: Generate attacks and watch dashboard
6. **Demo**: Use the 5-minute demo script

---

## 🎉 Summary

You now have:
- ✅ **3 different approaches** to choose from
- ✅ **Professional web dashboard** with real-time monitoring
- ✅ **Automated setup** with one-command installation
- ✅ **Complete documentation** for every step
- ✅ **Attack scenarios** ready to demonstrate
- ✅ **3-hour quick start** to working demo

**Recommended Path**:
1. Start with `QUICKSTART_ATTACK_LAB.md`
2. Use the simple OPNsense approach
3. Run `setup_log_server.sh` on Ubuntu
4. Access dashboard at `http://192.168.50.10:5000`
5. Start attacking! 🎯

---

**Questions? Check the troubleshooting sections in each guide.**

**Ready to start? Open `QUICKSTART_ATTACK_LAB.md`! 🚀**




















