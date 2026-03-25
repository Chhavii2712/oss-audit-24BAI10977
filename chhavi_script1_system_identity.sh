#!/bin/bash
# Script 1: System Identity Report
# Author: Chhavi Dubey | Reg No: 24BAI10977 | Slot: F11 | Date: 26 March 2026
# Course: Open Source Software (CSE0002) | VIT Bhopal
# Chosen Software: Python

STUDENT_NAME="Chhavi Dubey"
REG_NUMBER="24BAI10977"
SOFTWARE_CHOICE="Python"

KERNEL=$(uname -r)
ARCH=$(uname -m)
USER_NAME=$(whoami)
HOME_DIR=$HOME
UPTIME=$(uptime -p)
CURRENT_DATE=$(date '+%d %B %Y')
CURRENT_TIME=$(date '+%H:%M:%S')
DISTRO=$(grep '^PRETTY_NAME' /etc/os-release | cut -d= -f2 | tr -d '"')
PYTHON_VER=$(python3 --version 2>/dev/null || echo "Python3 not found")
PY_LICENSE="Python Software Foundation License (PSF) — Permissive Open Source"

echo "============================================================"
echo "  OPEN SOURCE AUDIT — $STUDENT_NAME ($REG_NUMBER)"
echo "  Software: $SOFTWARE_CHOICE"
echo "============================================================"
echo "  Distro     : $DISTRO"
echo "  Kernel     : $KERNEL ($ARCH)"
echo "  Python     : $PYTHON_VER"
echo "  User       : $USER_NAME | Home: $HOME_DIR"
echo "  Uptime     : $UPTIME"
echo "  Date/Time  : $CURRENT_DATE  $CURRENT_TIME"
echo "  License    : $PY_LICENSE"
echo "  Freedoms   : Run | Study | Redistribute | Modify and Share"
echo "============================================================"
