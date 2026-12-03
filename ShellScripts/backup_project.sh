#!/usr/bin/env bash
set -euo pipefail

TARGET_DIR="${1:-Linux}"
BACKUP_DIR="backup_output"
mkdir -p "$BACKUP_DIR"
STAMP=$(date +%Y%m%d_%H%M%S)
ARCHIVE_NAME="$BACKUP_DIR/${TARGET_DIR}_backup_${STAMP}.tar.gz"

tar -czf "$ARCHIVE_NAME" "$TARGET_DIR"
echo "Backup created: $ARCHIVE_NAME"
