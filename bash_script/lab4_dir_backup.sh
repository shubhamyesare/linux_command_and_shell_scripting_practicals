#!/bin/bash
#Take the backup everyday at 10:00AM
#29th Nov 2025
#DIM Team Mumbai
#This script will take the backup of files located at nov-2025 directory to /tmp

dest_path="/tmp/backup-shell/"
DATE=$(date +%d%m%y)
current_backup_dir="shell-$DATE"
export path=$(pwd)
final_dest="${dest_path}${current_backup_dir}"

mkdir -p "$final_dest"
echo $final_dest
cp $path/*.sh $final_dest
ls -l $final_dest

echo "Script executed successfully"
