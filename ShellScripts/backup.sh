#!/bin/bash

# Author: Your Name

if [ $# -eq 0 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

if [ ! -d "$1" ]; then
    echo "Error: Folder does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
FILENAME="backup_${TIMESTAMP}.tar.gz"

tar -czf "$BACKUP_DIR/$FILENAME" "$1"

SIZE=$(du -h "$BACKUP_DIR/$FILENAME" | cut -f1)

echo "Backup created successfully!"
echo "File: $FILENAME"
echo "Size: $SIZE"

echo "$(date): SUCCESS - $FILENAME" >> "$BACKUP_DIR/backup.log"


