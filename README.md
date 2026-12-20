# sentinel-linux

## What's Inside

- scripts/system-baseline.sh — read-only OS, CPU, RAM, disk, network, and /etc permissions audit.

- scripts/resource-alert.sh — process checks and threshold-based root disk usage alert (DISK_LIMIT).

- docs/linux-basics-reference.md — Linux administration command reference.

- scripts/log-error-scanner.sh — fetches a remote file/log with curl and scans for error lines with line numbers.

- scripts/aws-usage-report.sh — verifies AWS CLI credentials with aws sts get-caller-identity, then reports S3, EC2, Lambda, and IAM usage to both       
  terminal and resourcetrack.txt via tee -a.




## How to Run: 

- ./scripts/system-baseline.sh 

-  ./scripts/resource-alert.sh

- ./scripts/log-error-scanner.sh <url>

- ./scripts/aws-usage-report.sh

## Real Errors & Fixes:

- GitHub SSH Permission denied (publickey) — fixed by generating ~/.ssh/id_ed25519 and adding the public key to GitHub.

- set -e + grep early exit — learned that grep returns exit code 1 when nothing matches, which causes set -e to halt the script immediately.

- chmod 777 vs chmod 755 — learned never to use 777 on production scripts (it makes files world-writable); use 755 for scripts and 644/400 for configs 
  and keys
  