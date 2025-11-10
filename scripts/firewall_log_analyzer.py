#!/usr/bin/env python3
"""
Firewall Log Analyzer
Educational tool for analyzing Cisco ASA and OPNsense firewall logs

Usage: python3 firewall_log_analyzer.py [logfile]
"""

import re
import sys
from collections import Counter, defaultdict
from datetime import datetime
import argparse

class FirewallLogAnalyzer:
    def __init__(self, logfile):
        self.logfile = logfile
        self.logs = []
        self.load_logs()
    
    def load_logs(self):
        """Load and parse log file"""
        try:
            with open(self.logfile, 'r', encoding='utf-8', errors='ignore') as f:
                self.logs = f.readlines()
            print(f"[+] Loaded {len(self.logs)} log entries from {self.logfile}")
        except FileNotFoundError:
            print(f"[!] Error: File {self.logfile} not found")
            sys.exit(1)
        except Exception as e:
            print(f"[!] Error loading file: {e}")
            sys.exit(1)
    
    def extract_ips(self):
        """Extract all IP addresses from logs"""
        ip_pattern = r'\b(?:\d{1,3}\.){3}\d{1,3}\b'
        all_ips = []
        
        for log in self.logs:
            ips = re.findall(ip_pattern, log)
            all_ips.extend(ips)
        
        return all_ips
    
    def analyze_source_ips(self, top_n=10):
        """Analyze top source IP addresses"""
        print(f"\n{'='*60}")
        print(f"TOP {top_n} SOURCE IP ADDRESSES")
        print(f"{'='*60}")
        
        ips = self.extract_ips()
        ip_counter = Counter(ips)
        
        for i, (ip, count) in enumerate(ip_counter.most_common(top_n), 1):
            print(f"{i:2d}. {ip:15s} - {count:5d} occurrences")
        
        return ip_counter
    
    def analyze_actions(self):
        """Analyze firewall actions (permit, deny, block)"""
        print(f"\n{'='*60}")
        print("FIREWALL ACTIONS SUMMARY")
        print(f"{'='*60}")
        
        actions = {
            'permit': 0,
            'allow': 0,
            'deny': 0,
            'block': 0,
            'drop': 0,
            'reject': 0
        }
        
        for log in self.logs:
            log_lower = log.lower()
            for action in actions.keys():
                if action in log_lower:
                    actions[action] += 1
        
        total_actions = sum(actions.values())
        
        for action, count in sorted(actions.items(), key=lambda x: x[1], reverse=True):
            if count > 0:
                percentage = (count / total_actions * 100) if total_actions > 0 else 0
                print(f"{action.upper():10s} : {count:5d} ({percentage:5.2f}%)")
        
        return actions
    
    def analyze_ports(self, top_n=15):
        """Analyze destination ports"""
        print(f"\n{'='*60}")
        print(f"TOP {top_n} DESTINATION PORTS")
        print(f"{'='*60}")
        
        # Pattern to match various port formats in logs
        port_patterns = [
            r'port[:\s]+(\d+)',
            r'dpt[:\s=]+(\d+)',
            r':(\d{1,5})\s',
            r'/(\d{1,5})\s'
        ]
        
        ports = []
        for log in self.logs:
            for pattern in port_patterns:
                found_ports = re.findall(pattern, log)
                ports.extend([int(p) for p in found_ports if 0 < int(p) <= 65535])
        
        port_counter = Counter(ports)
        
        # Common port descriptions
        port_names = {
            20: 'FTP-Data', 21: 'FTP', 22: 'SSH', 23: 'Telnet',
            25: 'SMTP', 53: 'DNS', 80: 'HTTP', 110: 'POP3',
            143: 'IMAP', 443: 'HTTPS', 445: 'SMB', 3306: 'MySQL',
            3389: 'RDP', 5432: 'PostgreSQL', 8080: 'HTTP-Alt',
            8443: 'HTTPS-Alt', 27017: 'MongoDB'
        }
        
        for i, (port, count) in enumerate(port_counter.most_common(top_n), 1):
            service = port_names.get(port, 'Unknown')
            print(f"{i:2d}. Port {port:5d} ({service:15s}) - {count:5d} hits")
        
        return port_counter
    
    def analyze_protocols(self):
        """Analyze network protocols"""
        print(f"\n{'='*60}")
        print("PROTOCOL DISTRIBUTION")
        print(f"{'='*60}")
        
        protocols = defaultdict(int)
        
        protocol_patterns = {
            'TCP': r'\bTCP\b',
            'UDP': r'\bUDP\b',
            'ICMP': r'\bICMP\b',
            'HTTP': r'\bHTTP\b',
            'HTTPS': r'\bHTTPS\b',
            'DNS': r'\bDNS\b',
            'SSH': r'\bSSH\b',
            'FTP': r'\bFTP\b'
        }
        
        for log in self.logs:
            log_upper = log.upper()
            for protocol, pattern in protocol_patterns.items():
                if re.search(pattern, log_upper):
                    protocols[protocol] += 1
        
        total = sum(protocols.values())
        
        for protocol, count in sorted(protocols.items(), key=lambda x: x[1], reverse=True):
            percentage = (count / total * 100) if total > 0 else 0
            print(f"{protocol:10s} : {count:5d} ({percentage:5.2f}%)")
        
        return protocols
    
    def detect_port_scans(self, threshold=20):
        """Detect potential port scanning activity"""
        print(f"\n{'='*60}")
        print(f"PORT SCAN DETECTION (threshold: {threshold} ports)")
        print(f"{'='*60}")
        
        # Track unique ports per source IP
        ip_ports = defaultdict(set)
        
        ip_pattern = r'(?:from|src)[:\s]+(\d{1,3}\.\d{1,3}\.\d{1,3}\.\d{1,3})'
        port_pattern = r'(?:port|dpt)[:\s]+(\d+)'
        
        for log in self.logs:
            ip_match = re.search(ip_pattern, log)
            port_match = re.search(port_pattern, log)
            
            if ip_match and port_match:
                ip = ip_match.group(1)
                port = port_match.group(1)
                ip_ports[ip].add(port)
        
        # Find IPs accessing many different ports
        scanners = {ip: len(ports) for ip, ports in ip_ports.items() if len(ports) >= threshold}
        
        if scanners:
            print("\n[!] POTENTIAL PORT SCANS DETECTED:")
            for i, (ip, port_count) in enumerate(sorted(scanners.items(), key=lambda x: x[1], reverse=True), 1):
                print(f"{i:2d}. {ip:15s} - {port_count:3d} different ports accessed")
        else:
            print("[+] No port scans detected")
        
        return scanners
    
    def detect_brute_force(self, threshold=10):
        """Detect potential brute force attacks"""
        print(f"\n{'='*60}")
        print(f"BRUTE FORCE DETECTION (threshold: {threshold} attempts)")
        print(f"{'='*60}")
        
        # Track failed authentication attempts per IP
        failed_attempts = defaultdict(int)
        
        fail_patterns = [
            r'(?i)failed.*login',
            r'(?i)authentication.*failed',
            r'(?i)login.*failed',
            r'(?i)invalid.*user',
            r'(?i)failed.*password'
        ]
        
        ip_pattern = r'(?:from|src)[:\s]+(\d{1,3}\.\d{1,3}\.\d{1,3}\.\d{1,3})'
        
        for log in self.logs:
            # Check if log contains failed login pattern
            if any(re.search(pattern, log) for pattern in fail_patterns):
                ip_match = re.search(ip_pattern, log)
                if ip_match:
                    failed_attempts[ip_match.group(1)] += 1
        
        # Find IPs with many failed attempts
        attackers = {ip: count for ip, count in failed_attempts.items() if count >= threshold}
        
        if attackers:
            print("\n[!] POTENTIAL BRUTE FORCE DETECTED:")
            for i, (ip, count) in enumerate(sorted(attackers.items(), key=lambda x: x[1], reverse=True), 1):
                print(f"{i:2d}. {ip:15s} - {count:3d} failed attempts")
        else:
            print("[+] No brute force attempts detected")
        
        return attackers
    
    def timeline_analysis(self):
        """Analyze log timeline"""
        print(f"\n{'='*60}")
        print("TIMELINE ANALYSIS")
        print(f"{'='*60}")
        
        # Extract timestamps (common formats)
        timestamp_patterns = [
            r'(\w{3}\s+\d{1,2}\s+\d{2}:\d{2}:\d{2})',  # Jan 01 12:34:56
            r'(\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2})',  # 2024-01-01T12:34:56
        ]
        
        timestamps = []
        for log in self.logs:
            for pattern in timestamp_patterns:
                match = re.search(pattern, log)
                if match:
                    timestamps.append(match.group(1))
                    break
        
        if timestamps:
            print(f"First log entry: {timestamps[0]}")
            print(f"Last log entry:  {timestamps[-1]}")
            print(f"Total timespan:  {len(timestamps)} log entries")
        else:
            print("[!] No timestamps found in logs")
        
        return timestamps
    
    def search_logs(self, keyword):
        """Search for specific keyword in logs"""
        print(f"\n{'='*60}")
        print(f"SEARCH RESULTS FOR: '{keyword}'")
        print(f"{'='*60}")
        
        matches = [log for log in self.logs if keyword.lower() in log.lower()]
        
        print(f"Found {len(matches)} matching entries\n")
        
        if matches:
            print("Showing first 10 matches:\n")
            for i, log in enumerate(matches[:10], 1):
                print(f"{i}. {log.strip()[:100]}...")
        
        return matches
    
    def generate_report(self):
        """Generate comprehensive analysis report"""
        print("\n" + "="*60)
        print("FIREWALL LOG ANALYSIS REPORT")
        print("="*60)
        print(f"File: {self.logfile}")
        print(f"Total Entries: {len(self.logs)}")
        print(f"Generated: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
        
        # Run all analyses
        self.timeline_analysis()
        self.analyze_source_ips(10)
        self.analyze_actions()
        self.analyze_protocols()
        self.analyze_ports(15)
        self.detect_port_scans(20)
        self.detect_brute_force(10)
        
        print("\n" + "="*60)
        print("END OF REPORT")
        print("="*60 + "\n")

def main():
    parser = argparse.ArgumentParser(
        description='Analyze firewall logs for security events',
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog="""
Examples:
  python3 firewall_log_analyzer.py /var/log/cisco-asa.log
  python3 firewall_log_analyzer.py /var/log/opnsense.log --search "192.168.1.100"
  python3 firewall_log_analyzer.py /var/log/firewalls.log --full-report
        """
    )
    
    parser.add_argument('logfile', help='Path to log file')
    parser.add_argument('--search', '-s', help='Search for specific keyword')
    parser.add_argument('--full-report', '-f', action='store_true', help='Generate full analysis report')
    parser.add_argument('--ips', action='store_true', help='Show only IP analysis')
    parser.add_argument('--ports', action='store_true', help='Show only port analysis')
    parser.add_argument('--scans', action='store_true', help='Show only port scan detection')
    parser.add_argument('--brute', action='store_true', help='Show only brute force detection')
    
    args = parser.parse_args()
    
    # Create analyzer
    analyzer = FirewallLogAnalyzer(args.logfile)
    
    # Execute requested analysis
    if args.full_report:
        analyzer.generate_report()
    elif args.search:
        analyzer.search_logs(args.search)
    elif args.ips:
        analyzer.analyze_source_ips()
    elif args.ports:
        analyzer.analyze_ports()
    elif args.scans:
        analyzer.detect_port_scans()
    elif args.brute:
        analyzer.detect_brute_force()
    else:
        # Default: show summary
        analyzer.generate_report()

if __name__ == '__main__':
    main()

