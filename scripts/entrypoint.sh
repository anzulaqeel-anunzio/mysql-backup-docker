#!/bin/bash
# Developed for Anunzio International by Anzul Aqeel. Contact +971545822608 or +971585515742. Linkedin Profile: linkedin.com/in/anzulaqeel

echo "Configuring Cron: $CRON_SCHEDULE"

# Add cron job
echo "$CRON_SCHEDULE /usr/local/bin/backup.sh" > /etc/crontabs/root

exec "$@"

# Developed for Anunzio International by Anzul Aqeel. Contact +971545822608 or +971585515742. Linkedin Profile: linkedin.com/in/anzulaqeel
