#!/bin/bash
# Script 3: Disk and Permission Auditor
# Author: Chhavi Dubey | Reg No: 24BAI10977 | Slot: F11 | Date: 26 March 2026
# Course: Open Source Software (CSE0002) | VIT Bhopal

DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp" "/usr/lib" "/usr/share")

echo "================================================================"
echo "  DISK AND PERMISSION AUDITOR — Python Open Source Audit"
echo "================================================================"
printf "  %-22s %-12s %-10s %-10s %-8s\n" "DIRECTORY" "PERMS" "OWNER" "GROUP" "SIZE"
echo "  ------------------------------------------------------------------"

for DIR in "${DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        PERMS=$(ls -ld "$DIR" | awk '{print $1}')
        OWNER=$(ls -ld "$DIR" | awk '{print $3}')
        GROUP=$(ls -ld "$DIR" | awk '{print $4}')
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)
        printf "  %-22s %-12s %-10s %-10s %-8s\n" \
               "$DIR" "$PERMS" "$OWNER" "$GROUP" "${SIZE:-N/A}"
    else
        printf "  %-22s %s\n" "$DIR" "[NOT FOUND]"
    fi
done

echo ""
echo "  PYTHON-SPECIFIC PATHS:"
echo "  ------------------------------------------------------------------"
PY_PATHS=("/usr/bin/python3" "/usr/lib/python3" "/usr/lib/python3/dist-packages"
          "/usr/share/doc/python3" "$HOME/.local/lib")

for PPATH in "${PY_PATHS[@]}"; do
    if [ -e "$PPATH" ]; then
        PERMS=$(ls -ld "$PPATH" | awk '{print $1, $3, $4}')
        SIZE=$(du -sh "$PPATH" 2>/dev/null | cut -f1)
        echo "  $PPATH"
        echo "    Perms/Owner/Group : $PERMS | Size: ${SIZE:-N/A}"
    else
        echo "  $PPATH  — [NOT FOUND]"
    fi
done

echo ""
echo "  /usr/bin/python3 is root:root — prevents interpreter replacement."
echo "  ~/.local/lib is user-owned — pip install --user goes here safely."
echo "================================================================"
