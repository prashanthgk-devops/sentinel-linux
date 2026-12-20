# sentinel-linux

## What's Inside

- scripts/system-baseline.sh — read-only OS, CPU, RAM, disk, network, and /etc permissions audit.

- scripts/resource-alert.sh — process checks and threshold-based root disk usage alert (DISK_LIMIT).

- docs/linux-basics-reference.md — Linux administration command reference.


## How to Run: (./scripts/system-baseline.sh and ./scripts/resource-alert.sh)

## Real Errors & Fixes:

- GitHub SSH Permission denied (publickey) — fixed by generating ~/.ssh/id_ed25519 and adding the public key to GitHub.

- set -e + grep early exit — learned that grep returns exit code 1 when nothing matches, which causes set -e to halt the script immediately.