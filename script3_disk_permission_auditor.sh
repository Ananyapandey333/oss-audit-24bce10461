#!/bin/bash
# ============================================================
# Script 3: Disk and Permission Auditor
# Author: Ananya Rajesh Pandey | Roll No: 24BCE10461
# Course: Open Source Software | Chosen Software: MySQL
# Description: Loops through key system directories and
#              reports permissions, ownership, and disk usage.
#              Also audits MySQL-specific config directories.
# ============================================================

# --- List of standard system directories to audit ---
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp" "/var" "/usr/lib")

# --- MySQL-specific directories to check ---
MYSQL_DIRS=("/etc/mysql" "/var/lib/mysql" "/var/log/mysql" "/etc/my.cnf" "/etc/my.cnf.d")

# --- Header ---
echo "============================================================"
echo "         DISK AND PERMISSION AUDITOR"
echo "         Student: Ananya Rajesh Pandey | 24BCE10461"
echo "============================================================"
echo ""

# --- Section 1: System Directory Audit using a for loop ---
echo "------------------------------------------------------------"
echo "  SECTION 1: SYSTEM DIRECTORY AUDIT"
echo "------------------------------------------------------------"
printf "%-20s %-25s %-10s\n" "Directory" "Permissions (perm user grp)" "Size"
echo "------------------------------------------------------------"

# Loop through each directory in the DIRS array
for DIR in "${DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        # Extract permissions, owner user, and owner group using awk
        PERMS=$(ls -ld "$DIR" | awk '{print $1, $3, $4}')

        # Get human-readable size; suppress permission errors with 2>/dev/null
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)

        # Print formatted output
        printf "%-20s %-25s %-10s\n" "$DIR" "$PERMS" "${SIZE:-N/A}"
    else
        # Directory does not exist on this system
        printf "%-20s %s\n" "$DIR" "[Does not exist on this system]"
    fi
done

echo ""

# --- Section 2: MySQL Config Directory Audit ---
echo "------------------------------------------------------------"
echo "  SECTION 2: MYSQL-SPECIFIC DIRECTORY AUDIT"
echo "------------------------------------------------------------"
echo "  Checking MySQL installation footprint on this system..."
echo ""

FOUND_MYSQL=0   # Counter to track if any MySQL dir exists

# Loop through MySQL-specific paths
for MDIR in "${MYSQL_DIRS[@]}"; do
    if [ -d "$MDIR" ] || [ -f "$MDIR" ]; then
        # It exists — get permissions and size
        PERMS=$(ls -ld "$MDIR" | awk '{print $1, $3, $4}')
        SIZE=$(du -sh "$MDIR" 2>/dev/null | cut -f1)
        echo "  [FOUND]   $MDIR"
        echo "            Permissions : $PERMS"
        echo "            Size        : ${SIZE:-N/A}"
        echo ""
        FOUND_MYSQL=$((FOUND_MYSQL + 1))
    else
        echo "  [ABSENT]  $MDIR — not found on this system"
    fi
done

echo ""

# --- Section 3: Summary ---
echo "------------------------------------------------------------"
echo "  SUMMARY"
echo "------------------------------------------------------------"
echo "  System directories audited : ${#DIRS[@]}"
echo "  MySQL paths checked        : ${#MYSQL_DIRS[@]}"
echo "  MySQL paths found          : $FOUND_MYSQL"
echo ""

# Provide a note based on whether MySQL was found
if [ $FOUND_MYSQL -gt 0 ]; then
    echo "  [OK] MySQL appears to be installed. Directories located."
else
    echo "  [NOTE] MySQL directories not found. MySQL may not be installed."
    echo "         Install: sudo apt install mysql-server (Ubuntu/Debian)"
    echo "                  sudo dnf install mysql-server (RHEL/Fedora)"
fi

echo "============================================================"
echo ""
