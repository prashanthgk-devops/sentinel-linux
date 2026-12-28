#!/bin/bash
# Basic Linux check: user, permissions, disk, and processes

echo "=== User Info ==="
whoami
id

echo "=== Sudo Group ==="
cat /etc/group | grep sudo

echo "=== File Permissions ==="
ls -ld /etc/passwd /etc/shadow /tmp /var/log

echo "=== Disk Space ==="
df -h

echo "=== Running Processes ==="
ps -ef | head -n 10
