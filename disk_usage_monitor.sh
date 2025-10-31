#!/usr/bin/env bash
# disk_usage_monitor.sh
# Checks disk usage and warns if usage exceeds threshold.
# Usage: ./disk_usage_monitor.sh --threshold 80

set -euo pipefail

THRESHOLD=90

# Parse args (simple)
while [[ $# -gt 0 ]]; do
  case $1 in
    --threshold)
      THRESHOLD="$2"
      shift 2
      ;;
    -h|--help)
      echo "Usage: $0 [--threshold PERCENT]"
      exit 0
      ;;
    *)
      echo "Unknown arg: $1"
      exit 2
      ;;
  esac
done

echo "Checking filesystems with threshold: ${THRESHOLD}%"
# Header
printf "%-20s %-8s %-8s %-6s\n" "Filesystem" "Size" "Used" "Use%"

# Loop through df output (skip tmpfs and loop devices)
df -hP | awk 'NR>1 {print}' | while read -r line; do
  fs=$(echo "$line" | awk '{print $1}')
  size=$(echo "$line" | awk '{print $2}')
  used=$(echo "$line" | awk '{print $3}')
  usep=$(echo "$line" | awk '{print $5}' | tr -d '%')
  mount=$(echo "$line" | awk '{print $6}')
  # Only check normal filesystems
  if [[ "$fs" =~ ^/dev/ ]] || [[ "$fs" =~ ^/run/ ]] || [[ "$fs" =~ ^/mnt/ ]] || [[ "$fs" =~ ^/media/ ]]; then
    printf "%-20s %-8s %-8s %-6s\n" "$fs" "$size" "$used" "${usep}%"
    if [ "$usep" -ge "$THRESHOLD" ]; then
      echo "WARNING: $fs mounted on $mount usage is ${usep}% (threshold ${THRESHOLD}%)"
    fi
  fi
done
