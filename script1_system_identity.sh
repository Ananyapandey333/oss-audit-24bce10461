#!/bin/bash
# ============================================================
# Script 1: System Identity Report
# Author: Ananya Rajesh Pandey | Roll No: 24BCE10461
# Course: Open Source Software | Chosen Software: MySQL
# Description: Displays a welcome screen with system info
# ============================================================

# --- Variables ---
STUDENT_NAME="Ananya Rajesh Pandey"
ROLL_NO="24BCE10461"
SOFTWARE_CHOICE="MySQL"
SOFTWARE_LICENSE="GPL v2 / Commercial Dual License"

# --- Gather System Information using command substitution ---
KERNEL=$(uname -r)                          # Kernel version
DISTRO=$(cat /etc/os-release | grep PRETTY_NAME | cut -d= -f2 | tr -d '"')  # Distro name
USER_NAME=$(whoami)                         # Current logged-in user
HOME_DIR=$HOME                             # User's home directory
UPTIME=$(uptime -p)                        # Human-readable uptime
CURRENT_DATE=$(date '+%A, %d %B %Y')       # Full date
CURRENT_TIME=$(date '+%H:%M:%S')           # Current time

# --- Display Header ---
echo "============================================================"
echo "        OPEN SOURCE SOFTWARE AUDIT — SYSTEM IDENTITY       "
echo "============================================================"
echo ""

# --- Student Info ---
echo "  Student   : $STUDENT_NAME"
echo "  Roll No   : $ROLL_NO"
echo "  Software  : $SOFTWARE_CHOICE"
echo ""

# --- System Info ---
echo "------------------------------------------------------------"
echo "  SYSTEM INFORMATION"
echo "------------------------------------------------------------"
echo "  Distribution : $DISTRO"
echo "  Kernel       : $KERNEL"
echo "  Current User : $USER_NAME"
echo "  Home Dir     : $HOME_DIR"
echo "  Uptime       : $UPTIME"
echo "  Date         : $CURRENT_DATE"
echo "  Time         : $CURRENT_TIME"
echo ""

# --- License Info ---
echo "------------------------------------------------------------"
echo "  LICENSE INFORMATION"
echo "------------------------------------------------------------"
echo "  This system runs on Linux, licensed under GPL v2."
echo "  Chosen Software : $SOFTWARE_CHOICE"
echo "  License         : $SOFTWARE_LICENSE"
echo ""
echo "  The GPL (GNU General Public License) guarantees your"
echo "  freedom to run, study, share, and modify this software."
echo "============================================================"
echo ""
