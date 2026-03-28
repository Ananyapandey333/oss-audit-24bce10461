# oss-audit-24BCE10461

**The Open Source Audit — MySQL**
Open Source Software (OSS NGMC) Capstone Project

| Field | Details |
|---|---|
| **Student Name** | Ananya Rajesh Pandey |
| **Registration Number** | 24BCE10461 |
| **Course** | Open Source Software (NGMC) |
| **Chosen Software** | MySQL |
| **MySQL Licence** | GPL v2 / Commercial Dual Licence |

---

## About This Project

This repository contains the five shell scripts and supporting materials for the Open Source Audit capstone project. The audit covers MySQL — its origin story, its GPL v2 licence, its Linux footprint, the FOSS ecosystem it belongs to, and a critical comparison against its closest proprietary alternative (Microsoft SQL Server).

The project report (PDF) is submitted separately on the VITyarthi portal.

---

## Repository Structure

```
oss-audit-24BCE10461/
├── README.md
├── script1_system_identity.sh
├── script2_package_inspector.sh
├── script3_disk_permission_auditor.sh
├── script4_log_analyzer.sh
└── script5_manifesto_generator.sh
```

---

## Scripts Overview

### Script 1 — System Identity Report
**File:** `script1_system_identity.sh`

Displays a formatted welcome screen showing:
- Linux distribution name and kernel version
- Current logged-in user and home directory
- System uptime and current date/time
- Open-source licence information for the OS and chosen software

**Concepts:** Variables, command substitution `$()`, `echo` formatting, `uname`, `whoami`, `uptime`, `date`, `cat` with `grep` and `cut`

---

### Script 2 — FOSS Package Inspector
**File:** `script2_package_inspector.sh`

Checks whether MySQL (or a compatible package) is installed on the system, displays its version and licence details, and prints a philosophy note using a `case` statement.

**Concepts:** `if-then-else`, `case` statement, `rpm -qi` / `dpkg -l`, pipe with `grep`, `command -v` for package manager detection

---

### Script 3 — Disk and Permission Auditor
**File:** `script3_disk_permission_auditor.sh`

Loops through system directories (`/etc`, `/var/log`, `/home`, `/usr/bin`, `/tmp`, etc.) and reports permissions, ownership, and disk usage. A second section specifically audits MySQL's installation directories.

**Concepts:** `for` loop over array, `if [ -d ]`, `ls -ld` with `awk`, `du -sh` with `cut`, counter variables

---

### Script 4 — Log File Analyzer
**File:** `script4_log_analyzer.sh`

Reads a log file line by line, counts how many lines contain a keyword, and prints the last 5 matching lines. Supports a do-while style retry loop if the log file is empty.

**Concepts:** `while IFS= read -r`, `if-then` inside loop, counter variables, command-line arguments (`$1`, `$2`), default values, `grep + tail`, retry loop with `sleep`

**Usage:**
```bash
./script4_log_analyzer.sh /var/log/mysql/error.log error
./script4_log_analyzer.sh /var/log/syslog warning
```

---

### Script 5 — Open Source Manifesto Generator
**File:** `script5_manifesto_generator.sh`

Asks the user three interactive questions and generates a personalised open-source philosophy statement, saving it to a `.txt` file.

**Concepts:** `read -p` for interactive input, string concatenation, file output with `>` and `>>`, `date` command, `cat` to display output, alias concept (demonstrated in comments)

---

## How to Run the Scripts

### Step 1 — Clone the Repository
```bash
git clone https://github.com/<your-username>/oss-audit-24BCE10461.git
cd oss-audit-24BCE10461
```

### Step 2 — Make Scripts Executable
```bash
chmod +x script1_system_identity.sh
chmod +x script2_package_inspector.sh
chmod +x script3_disk_permission_auditor.sh
chmod +x script4_log_analyzer.sh
chmod +x script5_manifesto_generator.sh
```

### Step 3 — Run Each Script

**Script 1:**
```bash
./script1_system_identity.sh
```

**Script 2:**
```bash
./script2_package_inspector.sh
```

**Script 3:**
```bash
./script3_disk_permission_auditor.sh
```

**Script 4:**
```bash
# Provide a log file path and optional keyword
./script4_log_analyzer.sh /var/log/syslog error

# For MySQL-specific logs (if MySQL is installed):
./script4_log_analyzer.sh /var/log/mysql/error.log error
```

**Script 5:**
```bash
./script5_manifesto_generator.sh
# Follow the interactive prompts
```

---

## Dependencies

All scripts are written in standard `bash` and use only built-in Linux utilities:

| Utility | Used In | Purpose |
|---|---|---|
| `bash` | All scripts | Shell interpreter |
| `uname` | Script 1 | Kernel version |
| `whoami` | Scripts 1, 5 | Current user |
| `uptime` | Script 1 | System uptime |
| `date` | Scripts 1, 5 | Current date/time |
| `rpm` or `dpkg` | Script 2 | Package inspection |
| `grep` | Scripts 2, 4 | Pattern matching |
| `awk` | Scripts 1, 3 | Field extraction |
| `cut` | Scripts 1, 3 | Text processing |
| `du` | Script 3 | Disk usage |
| `ls` | Script 3 | File permissions |
| `tail` | Script 4 | Last N matching lines |

No additional packages need to be installed to run these scripts on a standard Linux system.

---

## Testing Environment

Scripts are designed to run on:
- **Ubuntu 20.04 / 22.04** (apt/dpkg based)
- **CentOS / RHEL / Fedora** (dnf/rpm based)
- Any modern Linux distribution with `bash` 4.0+

---

## Academic Integrity

All scripts and report content are original work by Ananya Rajesh Pandey (24BCE10461). Scripts were written, tested, and documented as part of the OSS NGMC capstone project requirements.

---

*VITyarthi | Open Source Software Capstone | 2024*
