#!/bin/bash

# Script to create a backup of a file with a random name
# Usage: ./backup_script.sh <source_file>

if [ $# -ne 1 ]; then
    echo "Usage: $0 <source_file>"
    exit 1
fi

SOURCE_FILE="$1"

if [ ! -f "$SOURCE_FILE" ]; then
    echo "Error: File '$SOURCE_FILE' does not exist."
    exit 1
fi

# Generate a random name for the backup
RANDOM_NAME="backup_$(date +%s)_$(openssl rand -hex 8).bak"

# Create the backup
cp "$SOURCE_FILE" "$RANDOM_NAME"

echo "Backup created: $RANDOM_NAME"