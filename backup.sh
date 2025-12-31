#!/bin/bash

# =========================
# Variables
# =========================
BACKUP_SRC="/var/www/app /etc"
BACKUP_DEST="/backups"
DATE=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="backup_$DATE.tar.gz"
LOG_FILE="/var/log/backup.log"
RETENTION_DAYS=7

# =========================
# Create backup directory if not exists
# =========================
mkdir -p $BACKUP_DEST

# =========================
# Take backup
# =========================
echo "[$(date)] Backup started" >> $LOG_FILE

tar -czf $BACKUP_DEST/$BACKUP_FILE $BACKUP_SRC

# =========================
# Check backup status
# =========================
if [ $? -eq 0 ]; then
    echo "[$(date)] Backup successful: $BACKUP_FILE" >> $LOG_FILE
else
    echo "[$(date)] Backup FAILED" >> $LOG_FILE
    exit 1
fi

# =========================
# Delete old backups
# =========================
find $BACKUP_DEST -type f -mtime +$RETENTION_DAYS -name "*.tar.gz" -exec rm -f {} \;

echo "[$(date)] Old backups older than $RETENTION_DAYS days deleted" >> $LOG_FILE
echo "[$(date)] Backup process completed" >> $LOG_FILE

