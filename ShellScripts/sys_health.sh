#!/usr/bin/env bash
set -euo pipefail

echo "=== System Health Check ==="
echo "Date & Time : $(date)"
echo "User & Host : $(whoami)@$(hostname)"
echo "Current Dir : $(pwd)"
echo "Disk Usage  :"
df -h .
