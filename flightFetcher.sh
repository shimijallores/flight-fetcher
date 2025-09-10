#!/bin/bash

MYSQL_PATH="/mnt/c/laragon/bin/mysql/mysql-8.0.30-winx64/bin/mysql.exe" 
DATABASE_HOST=127.0.0.1
DATABASE_PORT=3306
DATABASE_USERNAME=root
DATABASE_NAME=amadeus

read -p "Enter Flight Code: " flight_command departure_date origin_code destination_code

if [ "${flight_command^^}" = "AN" ]; then
    # Format the date
    FORMATTED_DATE=$(date -d "${departure_date}2025" +"%Y-%m-%d")

    # Get airport names
    origin_name=$(
        $MYSQL_PATH -h "$DATABASE_HOST" -P "$DATABASE_PORT" -u "$DATABASE_USERNAME" "$DATABASE_NAME" -N -B -e \
        "SELECT airport_name FROM airports WHERE iata = '${origin_code}' LIMIT 1;"
    )

    echo Origin: $origin_name

    destination_name=$(
        $MYSQL_PATH -h "$DATABASE_HOST" -P "$DATABASE_PORT" -u "$DATABASE_USERNAME" "$DATABASE_NAME" -N -B -e \
        "SELECT airport_name FROM airports WHERE iata = '${destination_code}' LIMIT 1;"
    )

    echo Destination: $destination_name

    # Build and run main query
    QUERY="
        SELECT 
            fs.date_departure AS 'Date Departure',
            fs.time_departure AS 'Time',
            air.airline AS 'Airline',
            craft.model AS 'Aircraft',
            fs.id AS 'Flight No.'
        FROM flight_schedules fs
        JOIN flight_routes fr ON fs.flight_route_id = fr.id   
        JOIN airports a_orig ON a_orig.id = fr.origin_airport_id
        JOIN airports a_dest ON a_dest.id = fr.destination_airport_id
        JOIN airlines air ON fr.airline_id = air.id
        JOIN aircraft craft ON craft.id = fs.aircraft_id
        WHERE fs.date_departure LIKE '%${FORMATTED_DATE}%' 
          AND a_orig.iata LIKE '%${origin_code}%'
          AND a_dest.iata LIKE '%${destination_code}%'
    "

    $MYSQL_PATH -h "$DATABASE_HOST" -P "$DATABASE_PORT" -u "$DATABASE_USERNAME" "$DATABASE_NAME" -e "$QUERY" 


else
    echo "Unknown command!"
fi
