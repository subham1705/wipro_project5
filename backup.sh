#!/bin/bash
set -e
trap 'echo "Error on line $LINENO"; exit 1' ERR

BACKUP_SRC="/home/$USER/Documents"
BACKUP_DEST="/home/$USER/Backups"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")

mkdir -p "$BACKUP_DEST"
tar -czf "$BACKUP_DEST/backup_$TIMESTAMP.tar.gz" -C "$BACKUP_SRC" .

echo "Backup created at $BACKUP_DEST/backup_$TIMESTAMP.tar.gz"
