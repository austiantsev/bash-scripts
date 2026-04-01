#!/bin/bash

SOURCE_DIR="$1"
BACKUP_DIR="$2"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

ARCHIVE_NAME="backup_$TIMESTAMP.tar.gz"

tar -czf "$BACKUP_DIR/$ARCHIVE_NAME" "$SOURCE_DIR"

LOG_FILE="backup.log"

echo "Backup of $SOURCE_DIR created at $(date) -> $ARCHIVE_NAME" >> "$LOG_FILE"