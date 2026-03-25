#!/bin/bash
# Script 2: FOSS Package Inspector
# Author: Chhavi Dubey | Reg No: 24BAI10977 | Slot: F11 | Date: 26 March 2026
# Course: Open Source Software (CSE0002) | VIT Bhopal

PACKAGE="${1:-python3}"

echo "================================================================"
echo "  FOSS PACKAGE INSPECTOR — Package: $PACKAGE"
echo "================================================================"

if dpkg -l "$PACKAGE" 2>/dev/null | grep -q "^ii"; then
    echo "  STATUS  : INSTALLED"
    VERSION=$(dpkg -l "$PACKAGE" | grep "^ii" | awk '{print $3}')
    echo "  Version : $VERSION"
    apt-cache show "$PACKAGE" 2>/dev/null | \
        grep -E "^(Maintainer|Homepage|Section)" | \
        awk -F': ' '{printf "  %-12s: %s\n", $1, $2}'
else
    echo "  STATUS  : NOT INSTALLED"
    echo "  To install: sudo apt install $PACKAGE"
fi

echo ""
echo "  OPEN SOURCE PHILOSOPHY NOTE:"
case "$PACKAGE" in
    python3|python*)
        echo "  Python: born in a holiday project in 1989, shared freely"
        echo "  and governed by a community ever since. The PSF License"
        echo "  lets anyone use it — even in proprietary products. That"
        echo "  openness is why Python now powers most of the world's AI." ;;
    git)        echo "  Git: Torvalds built it in 10 days; now every dev uses it." ;;
    linux-image*|linux*) echo "  Linux Kernel: the open foundation everything runs on." ;;
    apache2|nginx) echo "  Web server: free to use, audit, and improve." ;;
    mysql*|postgresql*) echo "  Database: open source at the core of web applications." ;;
    *) echo "  '$PACKAGE' is open source — its code is yours to read." ;;
esac
echo "================================================================"
