#!/usr/bin/env python3
"""
Real-Time Firewall Log Dashboard
Professional web-based log monitoring for GNS3 security lab

Features:
- Real-time log streaming
- Attack detection
- Statistics dashboard
- Visual alerts
- Export capabilities

Usage: sudo python3 realtime_log_dashboard.py
Access: http://localhost:5000
"""

from flask import Flask, render_template, Response, jsonify
import subprocess
import re
import json
from collections import defaultdict, deque
from datetime import datetime
import threading
import time

app = Flask(__name__)

# Global statistics
stats = {
    'total_events': 0,
    'blocked': 0,
    'allowed': 0,
    'attacks_detected': 0,
    'top_attackers': defaultdict(int),
    'top_ports': defaultdict(int),
    'protocols': defaultdict(int),
    'recent_logs': deque(maxlen=100)
}

# Attack detection thresholds
PORT_SCAN_THRESHOLD = 20  # Different ports from same IP
BRUTE_FORCE_THRESHOLD = 10  # Failed attempts from same IP

# Track potential attacks
attack_tracking = {
    'port_scans': defaultdict(set),  # IP -> set of ports
    'brute_force': defaultdict(int)   # IP -> failed attempt count
}

def parse_log_entry(log_line):
    """Parse a log entry and extract relevant information"""
    entry = {
        'timestamp': datetime.now().strftime('%H:%M:%S'),
        'raw': log_line,
        'action': 'unknown',
        'src_ip': None,
        'dst_ip': None,
        'port': None,
        'protocol': None,
        'severity': 'info'
    }
    
    # Extract action
    if any(word in log_line.lower() for word in ['block', 'deny', 'drop', 'reject']):
        entry['action'] = 'blocked'
        entry['severity'] = 'warning'
        stats['blocked'] += 1
    elif any(word in log_line.lower() for word in ['allow', 'permit', 'pass', 'accept']):
        entry['action'] = 'allowed'
        entry['severity'] = 'info'
        stats['allowed'] += 1
    
    # Extract IPs
    ip_pattern = r'\b(\d{1,3}\.\d{1,3}\.\d{1,3}\.\d{1,3})\b'
    ips = re.findall(ip_pattern, log_line)
    if len(ips) >= 1:
        entry['src_ip'] = ips[0]
        stats['top_attackers'][ips[0]] += 1
    if len(ips) >= 2:
        entry['dst_ip'] = ips[1]
    
    # Extract port
    port_patterns = [r'port[:\s]+(\d+)', r'dpt[:\s=]+(\d+)', r':(\d{2,5})\s']
    for pattern in port_patterns:
        port_match = re.search(pattern, log_line)
        if port_match:
            entry['port'] = int(port_match.group(1))
            stats['top_ports'][entry['port']] += 1
            break
    
    # Extract protocol
    for protocol in ['TCP', 'UDP', 'ICMP', 'HTTP', 'HTTPS', 'SSH', 'FTP']:
        if protocol in log_line.upper():
            entry['protocol'] = protocol
            stats['protocols'][protocol] += 1
            break
    
    # Detect attacks
    if entry['src_ip'] and entry['port']:
        # Port scan detection
        attack_tracking['port_scans'][entry['src_ip']].add(entry['port'])
        if len(attack_tracking['port_scans'][entry['src_ip']]) >= PORT_SCAN_THRESHOLD:
            entry['severity'] = 'danger'
            entry['attack_type'] = 'PORT_SCAN'
            stats['attacks_detected'] += 1
    
    # Brute force detection
    if any(word in log_line.lower() for word in ['failed', 'invalid', 'authentication']):
        if entry['src_ip']:
            attack_tracking['brute_force'][entry['src_ip']] += 1
            if attack_tracking['brute_force'][entry['src_ip']] >= BRUTE_FORCE_THRESHOLD:
                entry['severity'] = 'danger'
                entry['attack_type'] = 'BRUTE_FORCE'
                stats['attacks_detected'] += 1
    
    stats['total_events'] += 1
    stats['recent_logs'].append(entry)
    
    return entry

def tail_log_file(log_file='/var/log/firewall.log'):
    """Tail log file and yield entries"""
    try:
        proc = subprocess.Popen(['tail', '-f', log_file],
                              stdout=subprocess.PIPE,
                              stderr=subprocess.PIPE)
        while True:
            line = proc.stdout.readline()
            if line:
                yield line.decode('utf-8', errors='ignore').strip()
            time.sleep(0.1)
    except FileNotFoundError:
        # Fallback: generate demo data
        while True:
            demo_logs = [
                "Jan 01 12:34:56 OPNsense filterlog: block TCP 192.168.1.10:54321 -> 192.168.2.100:22",
                "Jan 01 12:34:57 OPNsense filterlog: allow HTTP 192.168.1.10:43210 -> 192.168.2.100:80",
                "Jan 01 12:34:58 OPNsense filterlog: block SSH 192.168.1.15:12345 -> 192.168.2.100:22",
            ]
            for log in demo_logs:
                yield log
                time.sleep(1)

@app.route('/')
def index():
    """Main dashboard page"""
    return render_template('dashboard.html')

@app.route('/stream')
def stream():
    """Server-Sent Events stream for real-time logs"""
    def generate():
        for log_line in tail_log_file():
            if log_line.strip():
                entry = parse_log_entry(log_line)
                yield f"data: {json.dumps(entry)}\n\n"
    
    return Response(generate(), mimetype='text/event-stream')

@app.route('/stats')
def get_stats():
    """Get current statistics"""
    # Get top 10 attackers
    top_attackers = sorted(
        stats['top_attackers'].items(),
        key=lambda x: x[1],
        reverse=True
    )[:10]
    
    # Get top 10 ports
    top_ports = sorted(
        stats['top_ports'].items(),
        key=lambda x: x[1],
        reverse=True
    )[:10]
    
    # Port names mapping
    port_names = {
        22: 'SSH', 23: 'Telnet', 80: 'HTTP', 443: 'HTTPS',
        21: 'FTP', 25: 'SMTP', 3389: 'RDP', 3306: 'MySQL'
    }
    
    top_ports_formatted = [
        {'port': port, 'name': port_names.get(port, 'Unknown'), 'count': count}
        for port, count in top_ports
    ]
    
    return jsonify({
        'total_events': stats['total_events'],
        'blocked': stats['blocked'],
        'allowed': stats['allowed'],
        'attacks_detected': stats['attacks_detected'],
        'top_attackers': [{'ip': ip, 'count': count} for ip, count in top_attackers],
        'top_ports': top_ports_formatted,
        'protocols': dict(stats['protocols'])
    })

@app.route('/clear')
def clear_stats():
    """Clear all statistics"""
    stats['total_events'] = 0
    stats['blocked'] = 0
    stats['allowed'] = 0
    stats['attacks_detected'] = 0
    stats['top_attackers'].clear()
    stats['top_ports'].clear()
    stats['protocols'].clear()
    stats['recent_logs'].clear()
    attack_tracking['port_scans'].clear()
    attack_tracking['brute_force'].clear()
    return jsonify({'status': 'cleared'})

if __name__ == '__main__':
    print("=" * 60)
    print("Firewall Log Dashboard Starting...")
    print("=" * 60)
    print("Access the dashboard at: http://0.0.0.0:5000")
    print("Press Ctrl+C to stop")
    print("=" * 60)
    
    app.run(host='0.0.0.0', port=5000, debug=False, threaded=True)




















