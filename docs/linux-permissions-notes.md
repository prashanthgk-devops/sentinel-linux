# Linux Deep Dive Notes (Day 9)

## Key Folders
- `/etc` — config files (like `/etc/passwd`, `/etc/group`)
- `/var/log` — system and app log files
- `/home` — normal user home folders
- `/tmp` — temporary files (cleared on reboot)
- `/bin` and `/usr/bin` — Linux commands

## Users & Permissions
- `whoami` — show current user
- `id` — show UID, GID, and groups
- `chmod 755 file.sh` — owner: rwx (7), group: r-x (5), others: r-x (5)
- `chmod +x file.sh` — make a script executable
- `chown user:group file` — change file owner and group

## Basic Vi Commands
- `i` — insert mode (start typing)
- `Esc` — back to command mode
- `:wq` — save and quit
- `:q!` — quit without saving

## Disk & Processes
- `df -h` — check disk space
- `df -i` — check inodes
- `ps -ef` — list running processes
- `top` — live CPU and memory usage
