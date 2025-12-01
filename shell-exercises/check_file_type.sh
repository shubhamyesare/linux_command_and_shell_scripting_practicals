#!/bin/bash
#Create a script that prompts the user for a filename, then checks if the file exists and whether it is a regular file or a directory.
read -p "Enter the filename: " file

if [ -e "$file" ]; then
	echo "file exist"

	if [ -f "$file" ]; then
		echo "It is regular file"
	elif [ -d "$file" ]; then
		echo "It is directory"
	else
		echo "It exist but not a regular file or directory"
	fi
else
	echo "File does not exit"
fi
