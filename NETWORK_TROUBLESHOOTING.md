# Network Troubleshooting - Internet Connectivity

**Purpose:** Diagnose and fix internet connectivity issues in GNS3 lab

---

## 📋 **Understanding NAT Network Ranges**

**Important:** GNS3 NAT can use different network ranges depending on configuration:

### **192.168.122.0/24 - Basic NAT (Linux Bridge)**
- **When used:** Basic NAT cloud (default GNS3 NAT)
- **Interface:** Linux bridge (virbr0)
- **Gateway:** Usually `192.168.122.1` or `192.168.122.2`
- **Status:** ✅ **Valid and working** - This is normal for basic NAT!
- **Use case:** Simple labs, local server, basic connectivity

### **192.168.136.0/24 - VMware NAT (VMnet8)**
- **When used:** NAT cloud configured with VMware Network Adapter VMnet8
- **Interface:** VMware NAT adapter (vmnet8)
- **Gateway:** Usually `192.168.136.2`
- **Status:** ✅ **Valid and working** - This is normal for VMware NAT!
- **Use case:** When you need VMware integration, multiadapter setups

**Both ranges are correct!** The choice depends on your NAT configuration.

---

## 🔍 **Diagnostic Steps**

When DHCP works but internet doesn't, follow these checks:

### **Step 1: Check IP Configuration**

**In Kali Terminal:**
```bash
# Check IP address
ip addr show eth0

# Check routing table
ip route

# Check DNS
cat /etc/resolv.conf
```

**Expected to see (either range is valid):**
- IP address: `192.168.122.xxx` (basic NAT) OR `192.168.136.xxx` (VMware NAT)
- Default route: `default via 192.168.122.2` OR `default via 192.168.136.2`
- DNS servers: `nameserver 192.168.122.2` OR `nameserver 192.168.136.2`

### **Step 2: Test Connectivity in Layers**

**Layer by layer testing:**

**Test 1: Ping the gateway**
```bash
# Ping default gateway (check your IP to determine which network you're on)
# If IP is 192.168.122.x, gateway is usually 192.168.122.2
ping 192.168.122.2

# If IP is 192.168.136.x, gateway is usually 192.168.136.2
ping 192.168.136.2

# If this works: ✅ Local network OK
# If this fails: ❌ Gateway issue
```

**Test 2: Ping external IP**
```bash
# Ping Google DNS
ping 8.8.8.8

# If this works: ✅ Routing OK, DNS issue
# If this fails: ❌ No internet routing
```

**Test 3: Ping domain name**
```bash
# Ping domain
ping google.com

# If this works: ✅ Everything OK!
# If this fails but 8.8.8.8 works: ❌ DNS issue
```

---

## ✅ **Common Fixes**

### **Fix 1: Missing Default Gateway**

**If `ip route` shows no default route:**

```bash
# Check your IP address first
ip addr show eth0

# Determine gateway based on your network:
# If IP is 192.168.122.x, gateway is usually 192.168.122.2
# If IP is 192.168.136.x, gateway is usually 192.168.136.2

# Add default route (replace with your actual gateway)
sudo ip route add default via 192.168.122.2    # For basic NAT
# OR
sudo ip route add default via 192.168.136.2    # For VMware NAT

# Verify
ip route

# Test
ping 8.8.8.8
```

### **Fix 2: Missing DNS**

**If DNS isn't configured:**

```bash
# Add DNS manually
echo "nameserver 8.8.8.8" | sudo tee /etc/resolv.conf
echo "nameserver 1.1.1.1" | sudo tee -a /etc/resolv.conf

# Test
ping google.com
```

### **Fix 3: Restart Network Service**

**Force network reconfiguration:**

```bash
# In Kali
sudo systemctl restart NetworkManager
sudo dhclient -r eth0  # Release
sudo dhclient eth0     # Renew

# In Metasploitable
sudo /etc/init.d/networking restart
sudo dhclient eth0
```

---

## 🎯 **Quick Diagnostic Commands**

Run these in Kali and check the output:

```bash
# 1. IP address (note which network range you're on)
ip addr show eth0

# 2. Gateway (check what gateway is configured)
ip route

# 3. Ping gateway (use the appropriate gateway for your network)
# For 192.168.122.x network:
ping -c 3 192.168.122.2
# OR for 192.168.136.x network:
ping -c 3 192.168.136.2

# 4. Ping internet (should work regardless of network range)
ping -c 3 8.8.8.8
```

**Note:** Both `192.168.122.x` and `192.168.136.x` are valid! The important thing is that:
- ✅ All devices are on the **same network range**
- ✅ Gateway is reachable
- ✅ Internet access works

---

**Created:** November 13, 2025


