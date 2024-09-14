#!/bin/bash

# Function to display usage
usage() {
    echo "Usage: $0 --uri <connection_url> --db <database_name> --out <output_directory>"
    exit 1
}

# Parse command-line arguments
while [[ "$#" -gt 0 ]]; do
    case $1 in
        --uri) conn_url="$2"; shift ;;
        --db) db_name="$2"; shift ;;
        --out) output_dir="$2"; shift ;;
        *) usage ;;
    esac
    shift
done

# Check if all arguments are provided
if [[ -z "$conn_url" || -z "$db_name" || -z "$output_dir" ]]; then
    usage
fi

# Run the mongodump command
mongodump --uri="$conn_url" --db="$db_name" --out="$output_dir"

# Check if the command was successful
if [[ $? -eq 0 ]]; then
    echo "Backup of database '$db_name' completed successfully."
else
    echo "Error occurred while backing up the database."
fi
