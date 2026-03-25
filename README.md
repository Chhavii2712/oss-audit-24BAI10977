# OSS Audit — Python
**Student Name:** Chhavi Dubey  
**Registration Number:** 24BAI10977  
**Course:** CSE0002 — Open Source Software | VIT Bhopal University  
**Software Audited:** Python Programming Language (PSF License)  
**Repository:** `oss-audit-24BAI10977`

---

## About This Project

This repository contains the five shell scripts for the Open Source Software Capstone Project — *The Open Source Audit*. The project audits **Python**, examining its origin story (Guido van Rossum, Christmas 1989), PSF License, philosophy, Linux footprint, FOSS ecosystem, and a comparison with proprietary alternatives (MATLAB).

---

## Repository Contents

| File | Description |
|------|-------------|
| `script1_system_identity.sh` | Displays system info: Python version, distro, kernel, uptime, user, and PSF License details |
| `script2_package_inspector.sh` | Checks if a FOSS package is installed, shows version/metadata, and prints a philosophy note (case statement) |
| `script3_disk_permission_auditor.sh` | Audits system directories and Python-specific paths: permissions, ownership, and disk usage using a for loop |
| `script4_log_analyzer.sh` | Reads a log file line by line, counts keyword matches, and displays the last 5 matches |
| `script5_manifesto_generator.sh` | Interactively generates and saves a personalised open-source philosophy statement |
| `README.md` | This file |

The project report PDF is submitted separately via the VITyarthi portal.

---

## Environment Requirements

- **OS:** Ubuntu 22.04 LTS or any Debian-based Linux
- **Shell:** Bash (version 4.0+)
- **Dependencies:** `python3`, `uname`, `whoami`, `uptime`, `dpkg`, `apt-cache`, `ls`, `du`, `grep`, `awk`, `cut`, `date` — install Python with `sudo apt install python3`
- **Permissions:** Script 4 may require `sudo` to read `/var/log/syslog`

---

## Setup Instructions

### Step 1 — Clone the repository
```bash
git clone https://github.com/[your-github-username]/oss-audit-24BAI10977.git
cd oss-audit-24BAI10977
```

### Step 2 — Make all scripts executable
```bash
chmod +x *.sh
```

---

## Running Each Script

### Script 1 — System Identity Report
Displays system info and Python license details.
```bash
./script1_system_identity.sh
```
**Expected output:** Python version, distribution name, kernel, uptime, user info, date/time, and PSF License statement.

---

### Script 2 — FOSS Package Inspector
Checks if a package is installed and prints a philosophy note.
```bash
# Inspect python3 (default)
./script2_package_inspector.sh

# Inspect a specific package
./script2_package_inspector.sh python3
./script2_package_inspector.sh git
./script2_package_inspector.sh apache2
```
**Expected output:** Package install status, version, and a philosophy note about the package.

---

### Script 3 — Disk and Permission Auditor
Audits system directories and Python-specific installation paths.
```bash
./script3_disk_permission_auditor.sh
```
**Expected output:** Formatted table of directories with permissions, owner, group, and size. Also checks `/usr/bin/python3`, `/usr/lib/python3`, `/usr/lib/python3/dist-packages`, and `~/.local/lib`.

---

### Script 4 — Log File Analyzer
Reads a log file and counts keyword matches.
```bash
# Analyse syslog for 'python' entries (default)
sudo ./script4_log_analyzer.sh /var/log/syslog python

# Search for pip/install events
sudo ./script4_log_analyzer.sh /var/log/syslog pip

# Custom keyword
sudo ./script4_log_analyzer.sh /var/log/syslog error
```
**Expected output:** Match count and the last 5 matching lines.

> **Note:** May require sudo or `adm` group membership: `sudo usermod -aG adm $USER`

---

### Script 5 — Open Source Manifesto Generator
Interactive — asks three questions and saves a personalised manifesto.
```bash
./script5_manifesto_generator.sh
```
**Follow the prompts:**
1. Enter a tool you use every day (e.g., `Python`, `bash`, `git`)
2. Enter one word for what software freedom means (e.g., `access`, `openness`)
3. Enter something you would build and share (e.g., `an AI study assistant`)

**Expected output:** A manifesto printed to the terminal and saved as `manifesto_[yourusername].txt`.

---

## Troubleshooting

| Issue | Solution |
|-------|----------|
| `Permission denied` on script | Run `chmod +x scriptname.sh` |
| `python3: command not found` | Install with `sudo apt install python3` |
| Log file not found (Script 4) | Script auto-detects fallbacks; or try `dmesg > /tmp/test.log && ./script4_log_analyzer.sh /tmp/test.log error` |
| `dpkg: not found` (Script 2) | Replace `dpkg -l` with `rpm -qa` for RPM-based systems |
| Script outputs nothing | Ensure Bash is your shell: `echo $SHELL` should show `/bin/bash` |

---

## License

These scripts are written for educational purposes as part of the VIT Bhopal OSS course. They may be freely used and modified.

---

*VIT Bhopal University | CSE0002 — Open Source Software | Capstone Project*
