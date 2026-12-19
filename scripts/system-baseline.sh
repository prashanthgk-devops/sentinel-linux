#!/bin/bash

echo "--- Date & User ---"
date
whoami
echo ""

echo "--- System Info ---"
hostname
uname -a
uptime
cat /etc/os-release
echo ""

echo "--- CPU & Memory ---"
nproc
lscpu | head -n 1
free -h
ps aux --sort=-%cpu | head -n 6
echo ""

echo "--- Disk Usage ---"
#human-readable output
df -h
#machine-readable output
df
echo ""

echo "--- Network Info ---"
ip a
ss -tln
echo ""

echo "--- Critical File Permissions ---"
ls -l /etc/passwd
ls -l /etc/group
ls -l /etc/shadow
