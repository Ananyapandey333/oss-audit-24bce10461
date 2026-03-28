#!/bin/bash
# ============================================================
# Script 4: Log File Analyzer
# Author: Ananya Rajesh Pandey | Roll No: 24BCE10461
# Course: Open Source Software | Chosen Software: MySQL
# Description: Reads a log file line by line, counts keyword
#              occurrences, and prints a summary with the last
#              5 matching lines. Accepts log file and keyword
#              as command-line arguments.
# Usage: ./script4_log_analyzer.sh <logfile> [keyword]
# Example: ./script4_log_analyzer.sh /var/log/mysql/error.log error
# ============================================================

# --- Accept command-line arguments ---
LOGFILE=$1                   # First argument: path to log file
KEYWORD=${2:-"error"}        # Second argument: keyword to search (default: "error")

COUNT=0                      # Counter for matching lines
MAX_RETRIES=3                # Max retries if file is empty
RETRY=0                      # Retry counter

# --- Header ---
echo "============================================================"
echo "              LOG FILE ANALYZER"
echo "         Student: Ananya Rajesh Pandey | 24BCE10461"
echo "============================================================"
echo ""

# --- Validate that a log file argument was provided ---
if [ -z "$LOGFILE" ]; then
    echo "[USAGE] ./script4_log_analyzer.sh <logfile> [keyword]"
    echo ""
    echo "  Common MySQL log locations:"
    echo "    /var/log/mysql/error.log       (Ubuntu/Debian)"
    echo "    /var/log/mysqld.log            (RHEL/CentOS)"
    echo "    /var/log/mariadb/mariadb.log   (MariaDB)"
    echo ""
    exit 1
fi

# --- Check if the file exists ---
if [ ! -f "$LOGFILE" ]; then
    echo "[ERROR] File not found: $LOGFILE"
    echo "        Please provide a valid log file path."
    exit 1
fi

echo "  Log File : $LOGFILE"
echo "  Keyword  : '$KEYWORD'"
echo ""

# --- Do-while style retry loop if file is empty ---
# This retries up to MAX_RETRIES times before giving up
while true; do
    # Check if the file is empty (size 0)
    if [ ! -s "$LOGFILE" ]; then
        RETRY=$((RETRY + 1))
        echo "[WARN] Log file appears to be empty. (Attempt $RETRY of $MAX_RETRIES)"

        # If we've hit the max retries, exit gracefully
        if [ $RETRY -ge $MAX_RETRIES ]; then
            echo "[INFO] File remained empty after $MAX_RETRIES checks. Exiting."
            exit 0
        fi

        # Wait 2 seconds before retrying (simulates waiting for log to populate)
        echo "       Retrying in 2 seconds..."
        sleep 2
    else
        # File has content — break out of the retry loop
        break
    fi
done

echo "------------------------------------------------------------"
echo "  SCANNING LOG FILE..."
echo "------------------------------------------------------------"

# --- Read the log file line by line using while-read loop ---
while IFS= read -r LINE; do
    # Check if the current line contains the keyword (case-insensitive with -i)
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))   # Increment the match counter
    fi
done < "$LOGFILE"              # Redirect file content into the while loop

echo ""
echo "------------------------------------------------------------"
echo "  RESULTS SUMMARY"
echo "------------------------------------------------------------"
echo "  Keyword   : '$KEYWORD'"
echo "  Log File  : $LOGFILE"
echo "  Matches   : $COUNT line(s) found"
echo ""

# --- Print last 5 matching lines using grep + tail ---
if [ $COUNT -gt 0 ]; then
    echo "------------------------------------------------------------"
    echo "  LAST 5 MATCHING LINES"
    echo "------------------------------------------------------------"
    grep -i "$KEYWORD" "$LOGFILE" | tail -5
    echo ""
else
    echo "  [INFO] No lines matched keyword '$KEYWORD' in the log file."
    echo "         The log may be clean, or try a different keyword."
fi

echo "============================================================"
echo ""
