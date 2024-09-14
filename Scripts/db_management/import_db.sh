#!/bin/bash

# Function to display usage
usage() {
    echo "Usage: $0 --uri <connection_url> --db <new_database_name> --backup <backup_folder>"
    exit 1
}

# Parse command-line arguments
while [[ "$#" -gt 0 ]]; do
    case $1 in
        --uri) conn_url="$2"; shift ;;
        --db) new_db_name="$2"; shift ;;
        --backup) backup_folder="$2"; shift ;;
        *) usage ;;
    esac
    shift
done

# Check if all arguments are provided
if [[ -z "$conn_url" || -z "$new_db_name" || -z "$backup_folder" ]]; then
    usage
fi

# Run the mongorestore command
mongorestore --uri="$conn_url" --db="$new_db_name" "$backup_folder"

# Check if the command was successful
if [[ $? -eq 0 ]]; then
    echo "Restoration of database '$new_db_name' completed successfully."
else
    echo "Error occurred while importing the database."
fi
