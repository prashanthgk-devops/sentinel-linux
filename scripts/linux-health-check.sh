#!/bin/bash
# Quick Linux Day-1 system, disk, inode, and process check (Prashanth G K)

set -e

echo "=== System Info ==="
hostname
uptime -p
whoami

echo ""
echo "=== Disk Usage (Space) ==="
df -h /

echo ""
echo "=== Disk Usage (Inodes) ==="
df -i /

echo ""
echo "=== Top 5 Memory Processes ==="
ps -eo pid,comm,%mem,%cpu --sort=-%mem | head -n 6
