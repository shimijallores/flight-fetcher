# Flight Fetcher Script

This Bash script allows you to search for flight schedules between two airports on a given date using MySQL. It pulls flight data from the `amadeus` database and displays it in a formatted table.

---

## 🔧 Requirements

- Bash shell (Linux/macOS/WSL on Windows)
- MySQL server with `amadeus` database
- MySQL client executable (configured via `MYSQL_PATH`)
- Your `airports`, `flight_schedules`, `flight_routes`, `airlines`, and `aircraft` tables properly populated

---

## 🗂️ Script Overview

The script performs the following:

1. Prompts the user for a flight search command with arguments.
2. Parses:
   - Flight command (should be `AN`)
   - Departure date (e.g., `15SEP`)
   - Origin airport IATA code (e.g., `MNL`)
   - Destination airport IATA code (e.g., `DVO`)
3. Looks up the full airport names for origin and destination.
4. Queries the database for all matching flights.
5. Displays the result with a custom header showing origin/destination.

---

## ⚙️ Configuration

Edit the script to configure your MySQL path and credentials:

```bash
MYSQL_PATH="/mnt/c/laragon/bin/mysql/mysql-8.0.30-winx64/bin/mysql.exe"
DATABASE_HOST=127.0.0.1
DATABASE_PORT=3306
DATABASE_USERNAME=root
DATABASE_NAME=amadeus
