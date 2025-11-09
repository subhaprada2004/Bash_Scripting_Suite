#!/bin/bash
# backup.sh - Automated system backup script for Capstone Project

set -o errexit
set -o nounset
set -o pipefail

LOG_FILE="$(pwd)/maintenance.log"
BACKUP_SRC="/home/$USER"                # change if you want different source
BACKUP_DEST="$(pwd)/backups"            # store backups inside project for demo
DATE=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$BACKUP_DEST/backup_$DATE.tar.gz"

mkdir -p "$BACKUP_DEST"

echo "[$(date +"%Y-%m-%d %H:%M:%S")] Starting backup: $BACKUP_SRC -> $BACKUP_FILE" | tee -a "$LOG_FILE"
