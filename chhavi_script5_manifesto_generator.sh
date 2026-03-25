#!/bin/bash
# Script 5: Open Source Manifesto Generator
# Author: Chhavi Dubey | Reg No: 24BAI10977 | Slot: F11 | Date: 26 March 2026
# Course: Open Source Software (CSE0002) | VIT Bhopal

# ALIAS CONCEPT: alias pyver='python3 --version'
# Aliases don't expand in scripts — use a function instead.
pyver() { python3 --version 2>/dev/null || echo "python3 not found"; }

echo "================================================================"
echo "  OPEN SOURCE MANIFESTO GENERATOR — Python Audit"
echo "================================================================"
echo "  Answer three questions. Your answers shape a personal open"
echo "  source philosophy statement saved as a .txt file."
echo ""

read -p "  1. An open-source tool you use every day: " TOOL
while [ -z "$TOOL" ]; do
    echo "     Please enter something (e.g. Python, bash, git)"
    read -p "  1. An open-source tool you use every day: " TOOL
done

read -p "  2. One word — what does software freedom mean to you? " FREEDOM
while [ -z "$FREEDOM" ]; do
    echo "     Please enter one word (e.g. access, openness, power)"
    read -p "  2. One word for software freedom: " FREEDOM
done

read -p "  3. Something you'd build and give away as open source: " BUILD
while [ -z "$BUILD" ]; do
    echo "     Please enter something you would build"
    read -p "  3. What you would build and share: " BUILD
done

DATE=$(date '+%d %B %Y')
PY_VERSION=$(pyver)
AUTHOR=$(whoami)
OUTPUT="manifesto_${AUTHOR}.txt"

echo ""
echo "  Writing manifesto to $OUTPUT..."
echo ""

echo "=================================================" > "$OUTPUT"
echo "  MY OPEN SOURCE MANIFESTO" >> "$OUTPUT"
echo "  Author : $AUTHOR | Date: $DATE" >> "$OUTPUT"
echo "  System : $PY_VERSION" >> "$OUTPUT"
echo "=================================================" >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "Every day, $TOOL is part of how I think and work." >> "$OUTPUT"
echo "That tool exists because someone chose to share it" >> "$OUTPUT"
echo "instead of sell it. Guido van Rossum did that with" >> "$OUTPUT"
echo "Python over Christmas 1989 — no crisis, no agenda," >> "$OUTPUT"
echo "just the belief that good ideas grow faster when" >> "$OUTPUT"
echo "they are given away. Thirty-five years later, Python" >> "$OUTPUT"
echo "is the language of science, AI, and the modern web." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "Software freedom, to me, means $FREEDOM. It means" >> "$OUTPUT"
echo "the tools I depend on are transparent — I can read" >> "$OUTPUT"
echo "them, question them, and improve them. The PSF License" >> "$OUTPUT"
echo "gives Python users all four freedoms. That is not a" >> "$OUTPUT"
echo "legal detail; it is a statement about who software" >> "$OUTPUT"
echo "is for." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "If I could build anything and release it freely, it" >> "$OUTPUT"
echo "would be $BUILD — because open knowledge compounds." >> "$OUTPUT"
echo "What I share today, someone else builds on tomorrow." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "Signed: $AUTHOR | $DATE" >> "$OUTPUT"
echo "=================================================" >> "$OUTPUT"

cat "$OUTPUT"
echo ""
echo "  Saved to: $OUTPUT"
echo "================================================================"
