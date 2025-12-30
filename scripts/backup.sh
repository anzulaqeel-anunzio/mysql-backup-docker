#!/bin/bash
# Developed for Anunzio International by Anzul Aqeel. Contact +971545822608 or +971585515742. Linkedin Profile: linkedin.com/in/anzulaqeel

TIMESTAMP=$(date +"%Y-%m-%d_%H%M%S")
FILENAME="/backups/${DB_NAME}_${TIMESTAMP}.sql.gz"

echo "[$(date)] Starting backup for ${DB_NAME}..."

mysqldump -h "$DB_HOST" -u "$DB_USER" -p"$DB_PASS" "$DB_NAME" | gzip > "$FILENAME"

if [ $? -eq 0 ]; then
  echo "[$(date)] Backup success: $FILENAME"
else
  echo "[$(date)] Backup failed!"
fi

# Developed for Anunzio International by Anzul Aqeel. Contact +971545822608 or +971585515742. Linkedin Profile: linkedin.com/in/anzulaqeel
