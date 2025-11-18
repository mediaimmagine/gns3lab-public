# 🎯 Next Steps - Internet Working!

**Status:** ✅ Internet connectivity verified  
**Next:** Test VM-to-VM connectivity and run first security scan

---

## 📋 **Step-by-Step Checklist**

### **Step 1: Check IP Addresses** ✅

**In Kali Linux:**
1. Right-click Kali in GNS3 → **Console**
2. Login: `kali` / `kali`
3. Open Terminal
4. Run: `ip addr show eth0`
5. **Note your Kali IP address** (e.g., `192.168.136.128`)

**In Metasploitable:**
1. Right-click Metasploitable in GNS3 → **Console**
2. Login: `msfadmin` / `msfadmin`
3. Run: `ifconfig eth0`
4. **Note your Metasploitable IP address** (e.g., `192.168.136.129`)

**Write down both IPs:**
- Kali IP: `_________________`
- Metasploitable IP: `_________________`

---

### **Step 2: Test VM-to-VM Connectivity** ✅

**From Kali Terminal:**

```bash
# Replace [Metasploitable_IP] with the IP you found above
ping [Metasploitable_IP]

# Example:
ping 192.168.136.129
```

**Expected result:**
```
PING 192.168.136.129 (192.168.136.129) 56(84) bytes of data.
64 bytes from 192.168.136.129: icmp_seq=1 ttl=64 time=0.5 ms
64 bytes from 192.168.136.129: icmp_seq=2 ttl=64 time=0.3 ms
64 bytes from 192.168.136.129: icmp_seq=3 ttl=64 time=0.4 ms
```

**Press Ctrl+C to stop ping**

**If ping works:** ✅ VMs can communicate!  
**If ping fails:** Check that both VMs are on the same network (same subnet)

---

### **Step 3: Test Reverse Connectivity** ✅

**From Metasploitable:**

```bash
# Replace [Kali_IP] with Kali's IP address
ping [Kali_IP]

# Example:
ping 192.168.136.128
```

**Press Ctrl+C after a few replies**

**If both directions work:** ✅ Full connectivity confirmed!

---

### **Step 4: Run Your First Nmap Scan** 🎯 **EXCITING!**

**From Kali Terminal:**

```bash
# Basic scan - replace with Metasploitable IP
nmap [Metasploitable_IP]

# Example:
nmap 192.168.136.129
```

**Expected output:**
```
Starting Nmap 7.94 ( https://nmap.org ) at 2025-11-15 10:00 UTC
Nmap scan report for 192.168.136.129
Host is up (0.0005s latency).
Not shown: 977 closed ports
PORT     STATE SERVICE
21/tcp   open  ftp
22/tcp   open  ssh
23/tcp   open  telnet
25/tcp   open  smtp
53/tcp   open  domain
80/tcp   open  http
111/tcp  open  rpcbind
139/tcp  open  netbios-ssn
445/tcp  open  microsoft-ds
512/tcp  open  exec
513/tcp  open  login
514/tcp  open  shell
1099/tcp open  rmiregistry
1524/tcp open  ingreslock
2049/tcp open  nfs
2121/tcp open  ccproxy-ftp
3306/tcp open  mysql
5432/tcp open  postgresql
5900/tcp open  vnc
6000/tcp open  X11
6667/tcp open  irc
8009/tcp open  ajp13
8180/tcp open  unknown

Nmap done: 1 IP address (1 host up) scanned in 2.34 seconds
```

**🎉 Congratulations!** You've just performed your first security scan!

---

### **Step 5: Run a More Detailed Scan** 🔍

**From Kali Terminal:**

```bash
# Service version detection
nmap -sV [Metasploitable_IP]

# Example:
nmap -sV 192.168.136.129
```

**This shows:**
- Service versions
- Operating system information
- More detailed port information

**Try it and see what services are running!**

---

### **Step 6: Test Web Access** 🌐

**From Kali Desktop:**

1. Open **Firefox** browser
2. Navigate to: `http://[Metasploitable_IP]`
   - Example: `http://192.168.136.129`
3. **You should see:** "Metasploitable2 - Linux" web page

**If you see the web page:** ✅ Web services are accessible!

---

### **Step 7: Save Your Project** 💾

**Don't lose your work!**

1. In GNS3: **File** → **Save** (or **Ctrl+S**)
2. Give it a name like: "Security Lab - Basic Test"
3. Project saved with all your devices and connections

---

## ✅ **Success Checklist**

After completing these steps, you should have:

- ✅ Kali IP address documented
- ✅ Metasploitable IP address documented
- ✅ Kali can ping Metasploitable
- ✅ Metasploitable can ping Kali
- ✅ Internet access works from both VMs
- ✅ First Nmap scan completed
- ✅ Service version scan completed
- ✅ Web access tested
- ✅ Project saved

**If all checked:** 🎉 **Your basic lab is fully functional!**

---

## 🚀 **What's Next?**

### **Immediate Next Steps:**

1. **Explore Metasploitable services:**
   - Try SSH: `ssh msfadmin@[Metasploitable_IP]`
   - Try FTP: `ftp [Metasploitable_IP]` (username: msfadmin, password: msfadmin)
   - Explore the web interface

2. **Practice more scans:**
   ```bash
   # Aggressive scan
   nmap -A [Metasploitable_IP]
   
   # Scan specific ports
   nmap -p 21,22,80,443 [Metasploitable_IP]
   
   # Full port scan (takes longer)
   nmap -p- [Metasploitable_IP]
   ```

### **Short-Term Goals (This Week):**

3. **Create OPNsense Firewall VM:**
   - Install from ISO
   - Add to topology
   - Segment network (attack network vs victim network)

4. **Create Ubuntu Log Server VM:**
   - Install from ISO
   - Configure for centralized logging
   - Deploy monitoring dashboard

5. **Build Advanced Topology:**
   - Add firewall between networks
   - Create separate attack and victim segments
   - Set up log collection

### **Medium-Term Goals:**

6. **Configure Firewall Rules:**
   - Set up security policies
   - Configure NAT/routing
   - Test firewall blocking

7. **Deploy Monitoring Dashboard:**
   - Set up log server
   - Configure OPNsense to send logs
   - View real-time attack monitoring

8. **Run Attack Scenarios:**
   - Port scans
   - Service exploitation
   - Brute force attacks
   - Monitor everything in dashboard

---

## 📚 **Reference Guides**

- **First Topology Guide:** `FIRST_TOPOLOGY_GUIDE.md`
- **Network Troubleshooting:** `NETWORK_TROUBLESHOOTING.md`
- **Attack Scenarios:** See `README.md` → Attack Scenarios section
- **Complete Lab Setup:** `docs/QUICKSTART_ATTACK_LAB.md`

---

## 🎓 **Learning Objectives Achieved**

By completing these steps, you've learned:

- ✅ How to check network configuration
- ✅ How to test connectivity between VMs
- ✅ How to perform basic reconnaissance (Nmap)
- ✅ How to identify open services
- ✅ How to access services remotely
- ✅ Basic security lab operations

**Great progress!** 🏆

---

**Created:** Current Session  
**Status:** Ready for next steps  
**Next Milestone:** First successful attack scenario






