#!/bin/bash
#Create a script that checks if a given file has read, write, and execute permissions for the owner.
read -p "Enter File Name: " file
if [ ! -e "$file" ]; then
	echo "File not exit"
	exit 1
fi

[ -r "$file" ] && echo "Owner has read permission" || echo "Owner does not have read permission"
[ -w "$file" ] && echo "Owner has write permission" || echo "Owner does not have write permission"
[ -x "$file" ] && echo "Owner has execute permission" || echo "Owner does not have execute permission"
