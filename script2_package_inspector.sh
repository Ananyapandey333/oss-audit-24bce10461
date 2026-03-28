#!/bin/bash
# ============================================================
# Script 2: FOSS Package Inspector
# Author: Ananya Rajesh Pandey | Roll No: 24BCE10461
# Course: Open Source Software | Chosen Software: MySQL
# Description: Checks if a FOSS package is installed,
#              displays its version/license, and prints
#              a philosophy note using a case statement.
# ============================================================

# --- Package to inspect ---
PACKAGE="mysql"   # Primary package name to check

# --- Helper function to detect package manager and query ---
check_package() {
    local pkg=$1

    # Detect if system uses RPM or DEB based package manager
    if command -v rpm &>/dev/null; then
        # RPM-based system (RHEL, CentOS, Fedora)
        if rpm -q "$pkg" &>/dev/null; then
            echo "[INFO] '$pkg' is INSTALLED (RPM-based system)."
            echo ""
            echo "--- Package Details ---"
            rpm -qi "$pkg" | grep -E 'Name|Version|License|Summary|URL'
            return 0
        else
            # Try common alternate names for MySQL on RPM systems
            for alt in mysql-server mysql-community-server mariadb mariadb-server; do
                if rpm -q "$alt" &>/dev/null; then
                    echo "[INFO] '$pkg' not found, but '$alt' is INSTALLED."
                    rpm -qi "$alt" | grep -E 'Name|Version|License|Summary|URL'
                    PACKAGE=$alt
                    return 0
                fi
            done
            echo "[WARN] '$pkg' is NOT installed on this system (RPM)."
            return 1
        fi

    elif command -v dpkg &>/dev/null; then
        # DEB-based system (Ubuntu, Debian)
        if dpkg -l "$pkg" 2>/dev/null | grep -q "^ii"; then
            echo "[INFO] '$pkg' is INSTALLED (DEB-based system)."
            echo ""
            echo "--- Package Details ---"
            dpkg -l "$pkg" | grep "^ii" | awk '{print "Name: "$2"\nVersion: "$3"\nArchitecture: "$4}'
            return 0
        else
            # Try alternate names for DEB systems
            for alt in mysql-server mysql-client default-mysql-server mariadb-server; do
                if dpkg -l "$alt" 2>/dev/null | grep -q "^ii"; then
                    echo "[INFO] '$pkg' not found, but '$alt' is INSTALLED."
                    dpkg -l "$alt" | grep "^ii"
                    PACKAGE=$alt
                    return 0
                fi
            done
            echo "[WARN] '$pkg' is NOT installed on this system (DEB)."
            return 1
        fi
    else
        echo "[ERROR] Cannot determine package manager. Neither rpm nor dpkg found."
        return 1
    fi
}

# --- Run the package check ---
echo "============================================================"
echo "           FOSS PACKAGE INSPECTOR"
echo "============================================================"
echo ""

check_package "$PACKAGE"
INSTALLED=$?

echo ""
echo "------------------------------------------------------------"
echo "  OPEN SOURCE PHILOSOPHY NOTE"
echo "------------------------------------------------------------"

# --- Case statement: print philosophy note based on package name ---
# This covers MySQL and several related/common FOSS packages
case "$PACKAGE" in
    mysql | mysql-server | mysql-community-server)
        echo "  MySQL: Open source at the heart of billions of"
        echo "  applications worldwide. Its dual-license model shows"
        echo "  how FOSS can power both the community and a business."
        ;;
    mariadb | mariadb-server)
        echo "  MariaDB: Born as a community fork of MySQL after Oracle's"
        echo "  acquisition, proving that open source communities can"
        echo "  fork and carry forward a project when freedom is at risk."
        ;;
    httpd | apache2)
        echo "  Apache HTTP Server: The web server that built the open"
        echo "  internet. Powers ~30% of all websites and is a pillar"
        echo "  of the Apache Software Foundation's FOSS mission."
        ;;
    firefox)
        echo "  Firefox: A nonprofit browser fighting for an open web."
        echo "  Maintained by Mozilla, it stands for user privacy and"
        echo "  freedom in a world dominated by proprietary browsers."
        ;;
    vlc)
        echo "  VLC: Built by students at École Centrale Paris to stream"
        echo "  video over a university network. Now plays anything, anywhere."
        echo "  A pure community-driven FOSS success story."
        ;;
    git)
        echo "  Git: Created by Linus Torvalds after a proprietary VCS"
        echo "  failed the Linux community. Became the universal standard"
        echo "  for version control — open, free, and unstoppable."
        ;;
    python3 | python)
        echo "  Python: Shaped entirely by its community via PEPs."
        echo "  The PSF License ensures it stays open and free for"
        echo "  education, research, and industry alike."
        ;;
    *)
        echo "  '$PACKAGE': Every open-source tool you use was built"
        echo "  by someone who chose to share their work freely."
        echo "  That choice is what powers the modern software world."
        ;;
esac

echo ""
echo "============================================================"
echo ""

# --- Exit with appropriate status ---
if [ $INSTALLED -eq 0 ]; then
    echo "[OK] Inspection complete. Package found on system."
else
    echo "[NOTE] Package not found. Install with:"
    echo "       Ubuntu/Debian : sudo apt install mysql-server"
    echo "       RHEL/CentOS   : sudo dnf install mysql-server"
fi
echo ""
