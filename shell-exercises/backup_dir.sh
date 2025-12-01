#!/bin/bash

# Ask user for directory to backup
echo -n "Enter directory path to backup: "
read src_dir

# Check if source directory exists
if [ ! -d "$src_dir" ]; then
    echo "Error: Directory does not exist!"
    exit 1
fi

# Create backup filename with timestamp
timestamp=$(date +"%Y-%m-%d_%H-%M-%S")
backup_file="backup_$timestamp.tar.gz"

# Perform backup
tar -czf "$backup_file" "$src_dir"
#tar → archiving tool
#-c → create
#-z → compress with gzip
#-f → filename
#tar -xzf backup_2025-11-25_19-34-10.tar.gz
#x → extract
echo "Backup completed successfully!"
echo "Backup file created: $backup_file"

