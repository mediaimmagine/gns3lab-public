#!/bin/bash
#
# GNS3 Firewall Log Server Setup Script
# Automated installation and configuration for Ubuntu Server
#
# Usage: sudo bash setup_log_server.sh
#

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Configuration
SYSLOG_IP="192.168.50.10"
LOG_DIR="/var/log"
DASHBOARD_DIR="/opt/firewall-dashboard"
DASHBOARD_PORT="5000"

echo "============================================="
echo "  GNS3 Firewall Log Server Setup"
echo "============================================="
echo ""

# Check if running as root
if [ "$EUID" -ne 0 ]; then 
    echo -e "${RED}ERROR: Please run as root (sudo)${NC}"
    exit 1
fi

echo -e "${GREEN}Step 1:${NC} Updating system packages..."
apt update -y
apt upgrade -y

echo -e "${GREEN}Step 2:${NC} Installing required packages..."
apt install -y \
    rsyslog \
    python3 \
    python3-pip \
    ufw \
    net-tools \
    curl \
    git

echo -e "${GREEN}Step 3:${NC} Installing Python dependencies..."
pip3 install flask

echo -e "${GREEN}Step 4:${NC} Configuring rsyslog..."

# Backup original rsyslog.conf
cp /etc/rsyslog.conf /etc/rsyslog.conf.backup

# Enable UDP and TCP syslog reception
if ! grep -q "module(load=\"imudp\")" /etc/rsyslog.conf; then
    cat >> /etc/rsyslog.conf << 'EOF'

# Enable UDP syslog reception
module(load="imudp")
input(type="imudp" port="514")

# Enable TCP syslog reception
module(load="imtcp")
input(type="imtcp" port="514")
EOF
fi

# Create firewall log separation rules
cat > /etc/rsyslog.d/10-firewall.conf << 'EOF'
# Cisco ASA Logs
:hostname, isequal, "ciscoasa" /var/log/cisco-asa.log
:hostname, isequal, "ciscoasa" ~

# OPNsense Logs
:hostname, contains, "OPNsense" /var/log/opnsense.log
:hostname, contains, "OPNsense" ~

# pfSense Logs
:hostname, contains, "pfSense" /var/log/pfsense.log
:hostname, contains, "pfSense" ~

# All firewall logs
:msg, contains, "firewall" /var/log/firewall.log
:msg, contains, "block" /var/log/firewall.log
:msg, contains, "deny" /var/log/firewall.log
EOF

# Create log files with proper permissions
touch /var/log/cisco-asa.log
touch /var/log/opnsense.log
touch /var/log/pfsense.log
touch /var/log/firewall.log
chmod 644 /var/log/*-asa.log /var/log/opnsense.log /var/log/pfsense.log /var/log/firewall.log
chown syslog:adm /var/log/*-asa.log /var/log/opnsense.log /var/log/pfsense.log /var/log/firewall.log

# Restart rsyslog
systemctl restart rsyslog
systemctl enable rsyslog

echo -e "${GREEN}Step 5:${NC} Configuring firewall (UFW)..."
ufw --force enable
ufw allow 22/tcp comment 'SSH'
ufw allow 514/tcp comment 'Syslog TCP'
ufw allow 514/udp comment 'Syslog UDP'
ufw allow ${DASHBOARD_PORT}/tcp comment 'Dashboard'

echo -e "${GREEN}Step 6:${NC} Installing dashboard application..."

# Create dashboard directory
mkdir -p ${DASHBOARD_DIR}
mkdir -p ${DASHBOARD_DIR}/templates

# Copy dashboard files (assuming they're in current directory)
if [ -f "realtime_log_dashboard.py" ]; then
    cp realtime_log_dashboard.py ${DASHBOARD_DIR}/
fi

if [ -f "templates/dashboard.html" ]; then
    cp templates/dashboard.html ${DASHBOARD_DIR}/templates/
fi

# Create systemd service for dashboard
cat > /etc/systemd/system/firewall-dashboard.service << EOF
[Unit]
Description=Firewall Log Dashboard
After=network.target rsyslog.service

[Service]
Type=simple
User=root
WorkingDirectory=${DASHBOARD_DIR}
ExecStart=/usr/bin/python3 ${DASHBOARD_DIR}/realtime_log_dashboard.py
Restart=on-failure
RestartSec=10

[Install]
WantedBy=multi-user.target
EOF

# Enable and start dashboard service
systemctl daemon-reload
systemctl enable firewall-dashboard.service
systemctl start firewall-dashboard.service

echo -e "${GREEN}Step 7:${NC} Creating monitoring scripts..."

# Create log monitoring script
cat > /usr/local/bin/monitor-logs.sh << 'EOF'
#!/bin/bash
# Real-time firewall log monitor

echo "==================================="
echo "  Firewall Log Monitor"
echo "==================================="
echo "Monitoring: /var/log/firewall.log"
echo "Press Ctrl+C to stop"
echo "==================================="
echo ""

tail -f /var/log/firewall.log | while read line; do
    if echo "$line" | grep -qi "block\|deny"; then
        echo -e "\033[0;31m[BLOCKED]\033[0m $line"
    elif echo "$line" | grep -qi "allow\|permit"; then
        echo -e "\033[0;32m[ALLOWED]\033[0m $line"
    else
        echo "$line"
    fi
done
EOF

chmod +x /usr/local/bin/monitor-logs.sh

# Create stats script
cat > /usr/local/bin/log-stats.sh << 'EOF'
#!/bin/bash
# Show firewall log statistics

LOG_FILE="/var/log/firewall.log"

echo "=========================================="
echo "  Firewall Log Statistics"
echo "=========================================="
echo ""

if [ -f "$LOG_FILE" ]; then
    echo "Total log entries: $(wc -l < $LOG_FILE)"
    echo "Blocked events:    $(grep -c -i 'block\|deny' $LOG_FILE 2>/dev/null || echo 0)"
    echo "Allowed events:    $(grep -c -i 'allow\|permit' $LOG_FILE 2>/dev/null || echo 0)"
    echo ""
    echo "Top 10 Source IPs:"
    grep -oP '\d{1,3}\.\d{1,3}\.\d{1,3}\.\d{1,3}' $LOG_FILE 2>/dev/null | sort | uniq -c | sort -rn | head -10 || echo "No IPs found"
    echo ""
else
    echo "Log file not found: $LOG_FILE"
fi
EOF

chmod +x /usr/local/bin/log-stats.sh

echo -e "${GREEN}Step 8:${NC} Setting up log rotation..."

cat > /etc/logrotate.d/firewall-logs << 'EOF'
/var/log/cisco-asa.log
/var/log/opnsense.log
/var/log/pfsense.log
/var/log/firewall.log
{
    daily
    rotate 30
    compress
    delaycompress
    missingok
    notifempty
    create 0644 syslog adm
    sharedscripts
    postrotate
        systemctl reload rsyslog > /dev/null 2>&1 || true
    endscript
}
EOF

echo -e "${GREEN}Step 9:${NC} Testing configuration..."

# Test rsyslog
if systemctl is-active --quiet rsyslog; then
    echo -e "${GREEN}✓${NC} rsyslog is running"
else
    echo -e "${RED}✗${NC} rsyslog is NOT running"
fi

# Test dashboard
sleep 2
if systemctl is-active --quiet firewall-dashboard; then
    echo -e "${GREEN}✓${NC} Dashboard is running"
else
    echo -e "${RED}✗${NC} Dashboard is NOT running"
fi

# Test syslog port
if netstat -ulnp | grep -q ":514"; then
    echo -e "${GREEN}✓${NC} Syslog is listening on UDP port 514"
else
    echo -e "${RED}✗${NC} Syslog is NOT listening on UDP port 514"
fi

# Send test log
logger -n 127.0.0.1 -P 514 "Test message from setup script"
sleep 1

if grep -q "Test message from setup script" /var/log/syslog 2>/dev/null; then
    echo -e "${GREEN}✓${NC} Syslog test message received"
else
    echo -e "${YELLOW}⚠${NC} Syslog test message NOT found (may take a moment)"
fi

echo ""
echo "============================================="
echo -e "${GREEN}Installation Complete!${NC}"
echo "============================================="
echo ""
echo "Next Steps:"
echo "1. Access dashboard at: http://${SYSLOG_IP}:${DASHBOARD_PORT}"
echo "2. Configure firewalls to send logs to: ${SYSLOG_IP}:514"
echo "3. Monitor logs in real-time: monitor-logs.sh"
echo "4. View statistics: log-stats.sh"
echo ""
echo "Log Files:"
echo "  - Cisco ASA:  /var/log/cisco-asa.log"
echo "  - OPNsense:   /var/log/opnsense.log"
echo "  - All:        /var/log/firewall.log"
echo ""
echo "Dashboard Service:"
echo "  - Status:  systemctl status firewall-dashboard"
echo "  - Start:   systemctl start firewall-dashboard"
echo "  - Stop:    systemctl stop firewall-dashboard"
echo "  - Restart: systemctl restart firewall-dashboard"
echo ""
echo "Useful Commands:"
echo "  - Test syslog: logger -n ${SYSLOG_IP} -P 514 'Test message'"
echo "  - Check logs:  tail -f /var/log/firewall.log"
echo "  - View stats:  log-stats.sh"
echo ""
echo "============================================="




















