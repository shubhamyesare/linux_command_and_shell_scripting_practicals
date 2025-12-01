#!/bin/bash
#Write a script to copy a file from a source path to a destination path provided as arguments. Handle cases where source or destination are invalid.

read -p "Enter source file path: " src
if [ ! -e "$src" ]; then
	echo "Error: source file '$src' does not exit or it is not regular file"
	exit 1
fi

read -p "Enter destination path: " dest
if [ ! -d "$dest" ]; then
	echo "Error: Destination directory '$dest' does not exit"
	exit 1
fi

cp $src $dest

if [ $? -eq 0 ]; then
	echo "file copied succesfully to '$dest'"
else
	echo "Error: Failed to copy file"
fi
