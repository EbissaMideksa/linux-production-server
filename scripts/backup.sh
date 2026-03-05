#!/bin/bash

# --------------------------------------
# Backup Script
# --------------------------------------
# This script creates compressed backups
# of important system configuration files.
#
# Backup target:
# /etc directory
#
# Output:
# /backup/config-backup-YYYY-MM-DD.tar.gz
# --------------------------------------

set -e

# Directory where backups will be stored
BACKUP_DIR="/backup"

# Source directory to backup
SOURCE="/etc"

# Generate date-based filename
DATE=$(date +%F)

echo "Starting backup process..."

# Create backup directory if it does not exist
mkdir -p $BACKUP_DIR

# Create compressed archive of configuration files
tar -czf $BACKUP_DIR/config-backup-$DATE.tar.gz $SOURCE

echo "Backup completed successfully."