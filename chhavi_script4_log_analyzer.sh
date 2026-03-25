#!/bin/bash
# Script 4: Log File Analyzer
# Author: Chhavi Dubey | Reg No: 24BAI10977 | Slot: F11 | Date: 26 March 2026
# Course: Open Source Software (CSE0002) | VIT Bhopal
# Usage: ./script4_log_analyzer.sh [logfile] [keyword]

LOGFILE=${1:-/var/log/syslog}
KEYWORD=${2:-"python"}
COUNT=0
MATCHING_LINES=()

echo "================================================================"
echo "  LOG FILE ANALYZER | File: $LOGFILE | Keyword: '$KEYWORD'"
echo "================================================================"

if [ ! -f "$LOGFILE" ]; then
    echo "  File '$LOGFILE' not found — trying fallbacks..."
    for FB in "/var/log/auth.log" "/var/log/kern.log" "/var/log/dmesg"; do
        if [ -f "$FB" ]; then
            echo "  Switching to: $FB"
            LOGFILE="$FB"
            break
        fi
    done
    [ ! -f "$LOGFILE" ] && echo "  No log file found." && exit 1
fi

echo "  Scanning..."
echo ""

while IFS= read -r LINE; do
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))
        MATCHING_LINES+=("$LINE")
    fi
done < "$LOGFILE"

echo "  Keyword '$KEYWORD' found in $COUNT line(s)"
echo ""

if [ "$COUNT" -gt 0 ]; then
    echo "  LAST 5 MATCHING LINES:"
    echo "  -------------------------------------------------------"
    TOTAL=${#MATCHING_LINES[@]}
    START=$(( TOTAL > 5 ? TOTAL - 5 : 0 ))
    for (( i=START; i<TOTAL; i++ )); do
        echo "  > ${MATCHING_LINES[$i]:0:100}"
    done
else
    echo "  No matches found. Try: error, pip, import, apt, service"
fi
echo "================================================================"
