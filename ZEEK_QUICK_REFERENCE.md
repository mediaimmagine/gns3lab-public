# 🔍 Zeek Quick Reference - GNS3 Security Lab

**Quick commands and tips for using Zeek in the lab**

---

## 🚀 Quick Start

### Start Zeek
```bash
sudo /opt/zeek/bin/zeekctl start
sudo /opt/zeek/bin/zeekctl status
```

### View Logs
```bash
# Real-time connection log
sudo tail -f /opt/zeek/logs/current/conn.log

# Real-time HTTP log
sudo tail -f /opt/zeek/logs/current/http.log

# All logs
sudo tail -f /opt/zeek/logs/current/*.log
```

---

## 📊 Common Log Analysis Commands

### View Connections
```bash
# All connections
sudo cat /opt/zeek/logs/current/conn.log | zeek-cut ts id.orig_h id.resp_h service

# Connections to Metasploitable
sudo cat /opt/zeek/logs/current/conn.log | grep 10.0.10.10 | zeek-cut ts id.orig_h id.resp_h id.resp_p

# Count connections
sudo cat /opt/zeek/logs/current/conn.log | wc -l
```

### View HTTP Traffic
```bash
# All HTTP requests
sudo cat /opt/zeek/logs/current/http.log | zeek-cut ts id.orig_h id.resp_h method uri status_code

# HTTP requests to Metasploitable
sudo cat /opt/zeek/logs/current/http.log | grep 10.0.10.10 | zeek-cut method uri status_code
```

### View Security Notices
```bash
# All security notices
sudo cat /opt/zeek/logs/current/notice.log | zeek-cut ts note msg src dst

# Notices related to attacks
sudo cat /opt/zeek/logs/current/notice.log | grep -i "scan\|attack\|exploit"
```

---

## 🔧 Zeek Management

### Control Zeek
```bash
sudo /opt/zeek/bin/zeekctl start      # Start
sudo /opt/zeek/bin/zeekctl stop       # Stop
sudo /opt/zeek/bin/zeekctl restart    # Restart
sudo /opt/zeek/bin/zeekctl status     # Status
sudo /opt/zeek/bin/zeekctl deploy     # Deploy config
```

### Check Configuration
```bash
sudo /opt/zeek/bin/zeekctl check      # Validate config
sudo /opt/zeek/bin/zeekctl logs       # View Zeek logs
```

---

## 📁 Log File Locations

| Log Type | Location | Description |
|----------|----------|-------------|
| **conn.log** | `/opt/zeek/logs/current/conn.log` | All connections |
| **http.log** | `/opt/zeek/logs/current/http.log` | HTTP traffic |
| **dns.log** | `/opt/zeek/logs/current/dns.log` | DNS queries |
| **ssl.log** | `/opt/zeek/logs/current/ssl.log` | SSL/TLS |
| **notice.log** | `/opt/zeek/logs/current/notice.log` | Security alerts |
| **files.log** | `/opt/zeek/logs/current/files.log` | File transfers |

---

## 🎯 Common Use Cases

### Detect Port Scan
```bash
# After running nmap from Kali
sudo cat /opt/zeek/logs/current/conn.log | grep 10.0.10.10 | zeek-cut id.orig_h id.resp_p state | sort -u
```

### Analyze HTTP Attacks
```bash
# View all HTTP requests during attack
sudo cat /opt/zeek/logs/current/http.log | zeek-cut ts id.orig_h method uri user_agent
```

### Find Failed Connections
```bash
# Connections that didn't establish
sudo cat /opt/zeek/logs/current/conn.log | grep -v "ESTABLISHED" | zeek-cut id.orig_h id.resp_h state
```

### Export to CSV
```bash
# Export connections to CSV
sudo cat /opt/zeek/logs/current/conn.log | zeek-cut -d ts id.orig_h id.resp_h service > /tmp/connections.csv
```

---

## 🐛 Troubleshooting

### Zeek Not Capturing
```bash
# Check interface promiscuous mode
ip link show eth1 | grep PROMISC

# Enable if needed
sudo ip link set eth1 promisc on
```

### No Logs Generated
```bash
# Check Zeek status
sudo /opt/zeek/bin/zeekctl status

# View errors
sudo /opt/zeek/bin/zeekctl logs
```

### Permission Denied
```bash
# Fix permissions
sudo chmod -R 755 /opt/zeek/logs
```

---

## 📚 IP Addresses Reference

| Device | IP Address | Purpose |
|--------|------------|---------|
| **Kali** | 10.0.20.10 | Attacker |
| **Metasploitable** | 10.0.10.10 | Victim |
| **Zeek VM** | 10.0.30.10 | Monitor |
| **Router Gi0/0** | 10.0.20.1 | Kali gateway |
| **Router Gi0/1** | 10.0.10.1 | Metasploitable gateway |
| **Router Gi0/3** | 10.0.30.1 | Zeek gateway |

---

**Quick Help:** Run `zeek-logs.sh` for interactive log viewer


