#!/usr/bin/env bash
# sentinel-linux: Linux / EC2 Host Health & Security Baseline Audit
set -euo pipefail

DISK_THRESHOLD=80

echo "=================================================="
echo "  SENTINEL-LINUX | HOST BASELINE AUDIT"
echo "  Timestamp : $(date '+%Y-%m-%d %H:%M:%S %Z')"
echo "=================================================="

echo -e "\n[1] SYSTEM & KERNEL"
echo "  Hostname  : $(hostname)"
echo "  OS        : $(grep PRETTY_NAME /etc/os-release | cut -d= -f2 | tr -d '\"')"
echo "  Kernel    : $(uname -r)"
echo "  Uptime    : $(uptime -p)"

echo -e "\n[2] CPU & MEMORY"
echo "  CPU Cores : $(nproc)"
echo "  Load Avg  : $(awk '{print $1, $2, $3}' /proc/loadavg)"
free -h | awk 'NR==1 || NR==2 {printf "  %-10s %-10s %-10s %-10s\n", $1, $2, $3, $4}'

echo -e "\n[3] ROOT DISK USAGE"
DISK_PCT=$(df / | awk 'NR==2 {gsub("%",""); print $5}')
echo "  Root (/)  : ${DISK_PCT}% used"
if [ "$DISK_PCT" -ge "$DISK_THRESHOLD" ]; then
  echo "  Status    : [ALERT] Disk usage exceeds ${DISK_THRESHOLD}%!"
else
  echo "  Status    : [OK] Within threshold (<${DISK_THRESHOLD}%)"
fi

echo -e "\n[4] LISTENING NETWORK PORTS (Top 10)"
ss -tuln | head -n 11

echo -e "\n[5] FAILED SYSTEMD SERVICES"
FAILED=$(systemctl --failed --no-pager --no-legend || true)
if [ -z "$FAILED" ]; then
  echo "  [OK] Zero failed systemd services."
else
  echo "$FAILED"
fi

echo -e "\n[6] SSH HARDENING CHECK"
if [ -r /etc/ssh/sshd_config ]; then
  grep -Ei '^(PermitRootLogin|PasswordAuthentication)' /etc/ssh/sshd_config || echo "  Defaults active (no explicit overrides set)."
else
  echo "  [INFO] /etc/ssh/sshd_config not present or requires sudo (normal on local desktop without openssh-server)."
fi

echo -e "\n=================================================="
echo "  AUDIT COMPLETE"
echo "=================================================="
