# Developed for Anunzio International by Anzul Aqeel. Contact +971545822608 or +971585515742. Linkedin Profile: linkedin.com/in/anzulaqeel

FROM alpine:3.18

# Install client packages
RUN apk add --no-cache mysql-client gzip bash

# Copy Scripts
COPY scripts/backup.sh /usr/local/bin/backup.sh
COPY scripts/entrypoint.sh /entrypoint.sh

RUN chmod +x /usr/local/bin/backup.sh /entrypoint.sh

ENV CRON_SCHEDULE="0 3 * * *"
ENV DB_HOST=localhost
ENV DB_USER=root
ENV DB_PASS=password
ENV DB_NAME=test

ENTRYPOINT ["/entrypoint.sh"]
CMD ["crond", "-f", "-l", "8"]

# Developed for Anunzio International by Anzul Aqeel. Contact +971545822608 or +971585515742. Linkedin Profile: linkedin.com/in/anzulaqeel
