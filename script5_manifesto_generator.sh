#!/bin/bash
# ============================================================
# Script 5: Open Source Manifesto Generator
# Author: Ananya Rajesh Pandey | Roll No: 24BCE10461
# Course: Open Source Software | Chosen Software: MySQL
# Description: Asks the user three interactive questions,
#              then generates a personalised open source
#              philosophy statement and saves it to a .txt file.
# Concepts: read, string concatenation, file output (>/>>/cat),
#           date command, aliases (demonstrated in comments)
# ============================================================

# --- Alias concept demonstration (aliases are not exported to scripts) ---
# In an interactive shell, one might define:
#   alias today='date +%d\ %B\ %Y'
# In scripts we use the equivalent direct command substitution instead:
#   DATE=$(date '+%d %B %Y')
# This is because aliases are not inherited by non-interactive bash scripts.

# --- Header ---
echo "============================================================"
echo "       OPEN SOURCE MANIFESTO GENERATOR"
echo "       Student: Ananya Rajesh Pandey | 24BCE10461"
echo "============================================================"
echo ""
echo "  Answer three questions to generate your personal"
echo "  open source philosophy manifesto."
echo ""
echo "------------------------------------------------------------"

# --- Question 1: Daily open-source tool ---
read -p "  1. Name one open-source tool you use every day: " TOOL

# --- Question 2: What freedom means to the user ---
read -p "  2. In one word, what does 'freedom' mean to you? " FREEDOM

# --- Question 3: Something they would build and share ---
read -p "  3. Name one thing you would build and share freely: " BUILD

# --- Capture current date using the date command ---
DATE=$(date '+%d %B %Y')

# --- Define the output filename using the current user's name ---
OUTPUT="manifesto_$(whoami).txt"

echo ""
echo "------------------------------------------------------------"
echo "  Generating your manifesto..."
echo "------------------------------------------------------------"
echo ""

# --- Compose the manifesto paragraph using string concatenation ---
# Each echo >> appends a new line to the output file
# Using > for the first line to create/overwrite the file fresh

# Write the manifesto header to the file (> creates or overwrites)
echo "============================================================" > "$OUTPUT"
echo "  MY OPEN SOURCE MANIFESTO" >> "$OUTPUT"
echo "  Generated on: $DATE" >> "$OUTPUT"
echo "  Author: $(whoami)" >> "$OUTPUT"
echo "============================================================" >> "$OUTPUT"
echo "" >> "$OUTPUT"

# Write the personalised paragraph by concatenating user inputs
echo "  Every day, I rely on $TOOL — a piece of software" >> "$OUTPUT"
echo "  that someone built, shared, and gave to the world for free." >> "$OUTPUT"
echo "  To me, freedom means $FREEDOM." >> "$OUTPUT"
echo "  In the spirit of open source, that is exactly what I believe" >> "$OUTPUT"
echo "  software should embody: the freedom to run, study, modify," >> "$OUTPUT"
echo "  and share without restriction." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "  I believe that knowledge grows when it is shared, not hoarded." >> "$OUTPUT"
echo "  The developers who built tools like MySQL, Linux, Git, and" >> "$OUTPUT"
echo "  Python did not keep their work locked away — they opened it" >> "$OUTPUT"
echo "  to the world. I carry that spirit forward." >> "$OUTPUT"
echo "  One day, I will build $BUILD and release it freely," >> "$OUTPUT"
echo "  so that someone I have never met can use it, improve it," >> "$OUTPUT"
echo "  and pass it on — just as others have done for me." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "  This is my commitment to the open source way." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "============================================================" >> "$OUTPUT"

# --- Confirm the file was saved ---
echo "  [OK] Manifesto saved to: $OUTPUT"
echo ""

# --- Display the manifesto using cat ---
echo "------------------------------------------------------------"
echo "  YOUR MANIFESTO:"
echo "------------------------------------------------------------"
cat "$OUTPUT"
echo ""
echo "============================================================"
echo ""
