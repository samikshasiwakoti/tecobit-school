#!/bin/bash

# Load environment variables
source ../.env

TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_DIR="../backups"

# Create backup directory if it doesn't exist
mkdir -p $BACKUP_DIR

# Backup Database
echo "Backing up database..."
docker exec tecobit_school_db mysqldump -u$DB_USER -p$DB_PASSWORD $DB_NAME > $BACKUP_DIR/db_$TIMESTAMP.sql

# Backup Uploads
echo "Backing up uploads..."
tar -czf $BACKUP_DIR/uploads_$TIMESTAMP.tar.gz ../wordpress/wp-content/uploads

echo "Backup complete: $TIMESTAMP"
