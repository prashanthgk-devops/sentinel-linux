# Linux Fundamentals Reference

Core Linux commands practiced and verified on Ubuntu 

# 1. System, Date & Hardware
 `date` / `cal` — Current date/time and calendar
 `hostname` / `uname -a` / `uptime` — Hostname, kernel/architecture, and system load
 `cat /etc/os-release` — OS distribution details
 `nproc` / `lscpu` / `free -h` / `top` — CPU cores, hardware specs, RAM, and live process monitor
 `df` / `df -h` — Disk usage (blocks vs. human-readable)
 `env` — View active environment variables *(avoid dumping in shared logs)*

# 2. Networking
 `ip addr show` / `ip a` — View network interfaces and IP addresses
 `ss -tln` — View listening TCP ports

# 3. Users, Navigation & Directories
 `whoami` — Current logged-in user
 `pwd` — Print working directory
 `cd` / `cd ..` / `cd ../..` — Navigate home or up parent directories
 `ls -l /` / `ls -l /usr` / `ls -la` / `ls -a` / `ls -r` — List files (long format, hidden files, reverse order)

# 4. File Operations & Wildcards
 `touch testfile.txt` / `file testfile.txt` — Create empty file / inspect file type
 `mv testfile.txt testfile2.txt` — Rename or move files
 `mkdir testdir` / `mkdir testdir1 testdir2 testdir3` — Create single or multiple directories
 `cp testfile2.txt testdir1/` — Copy file into directory
 `rm testfile2.txt` / `rm -r testdir1 testdir2 testdir3` — Remove files and directories recursively
 `nano testfile.txt` — Edit file in terminal text editor
 Wildcards:
 `ls *.txt` — All `.txt` files
 `cp file?.txt backup/` — Single-character wildcard match
 `rm [0-9]*.txt` / `rm [0-9]*.log` — Files starting with a digit
 `ls [abc]*.txt` — Files starting with `a`, `b`, or `c` ending in `.txt`
 `ls file[!1-5].txt` — Negated range (excludes 1–5)
 `ls g*.txt` — Files starting with `g`

# 5. Permissions & Root Access
 `ls -l /etc/passwd /etc/group /etc/shadow` — Inspect user, group, and shadow password file permissions
 `chmod 644 testfile.txt` / `chmod 24 testfile.txt` — Change file permissions using octal notation
 `su -` / `sudo -i` — Switch to root shell (`Ctrl + D` to exit)
