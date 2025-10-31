# 🐧 Linux-Automation-Scripts

Collection of clean, production-style scripts for common Linux administration tasks.
This repository is portfolio-ready and intended to show practical automation skills.

## Included Script
- `disk_usage_monitor.sh` — checks disk usage and prints warnings; exit code indicates status.

## Quick Start
1. Ensure the script has execute permission:
   ```bash
   chmod +x disk_usage_monitor.sh
   ```
2. Run it directly:
   ```bash
   ./disk_usage_monitor.sh --threshold 80
   ```
   This checks all mounted filesystems and prints any that exceed the threshold (default 90%).

## Example
```text
WARNING: /dev/sda1 usage is 92% (threshold 80%)
```

## Notes for beginners
- This script uses standard POSIX tools (`df`, `awk`, `expr`).
- It is safe to run; it only reads filesystem usage and prints messages.

---

**Author:** George Kurian (Subinmeister)
