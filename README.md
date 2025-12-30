# MySQL/MariaDB Auto-Backup Container

A Docker container that automatically dumps a MySQL or MariaDB database to a volume/folder on a scheduled interval.

## Features

-   **Cron-based**: Uses `crond` to schedule backups.
-   **Environment Config**: Configure host, user, password, and cron schedule via ENV.
-   **Timestamped**: Backups are saved with YYYY-MM-DD-HHMMSS format.

## Installation

1.  **Clone the repository**.
2.  **Build**:
    ```bash
    docker build -t db-backup .
    ```
3.  **Run**:
    ```bash
    docker run -d \
      -e DB_HOST=mysql_container \
      -e DB_USER=root \
      -e DB_PASS=secret \
      -e DB_NAME=mydb \
      -e CRON_SCHEDULE="0 3 * * *" \
      -v $(pwd)/backups:/backups \
      --network my-db-network \
      db-backup
    ```

## Usage

Check the mapped `/backups` folder for `.sql.gz` files.

## Contact

Developed for Anunzio International by Anzul Aqeel.
Contact +971545822608 or +971585515742.

## License

MIT


---
### 🔗 Part of the "Ultimate Utility Toolkit"
This tool is part of the **[Anunzio International Utility Toolkit](https://github.com/anzulaqeel-anunzio/ultimate-utility-toolkit)**.
Check out the full collection of **180+ developer tools, scripts, and templates** in the master repository.

Developed for Anunzio International by Anzul Aqeel.
