# Recon Tool v2 – Bash Reconnaissance Automation

## 📌 Description
Recon Tool v2 is a **Bash-based automated reconnaissance framework** designed to perform essential information gathering tasks used in penetration testing.

This tool combines multiple recon phases into a single, modular script and generates a clean report for analysis.

---

## 🔍 Features
- DNS Reconnaissance (A, NS, MX records)
- Subdomain Enumeration (wordlist-based)
- Port Scanning using Netcat
- Web Enumeration (HTTP status & server headers)
- Directory Brute-Forcing
- Automated report generation

---

## 🛠 Tools & Concepts Used
- Bash scripting
- Linux networking utilities
- curl, dig, nc
- Loops, functions, arrays
- File handling & automation

---

## 📂 Files
- `recon-v2.sh` → Main recon automation script  
- `subs.txt` → Subdomain wordlist  
- `paths.txt` → Directory brute-force wordlist  

---

## 🚀 Usage

```bash
chmod +x recon-v2.sh
./recon-v2.sh
