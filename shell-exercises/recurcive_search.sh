#!/bin/bash
#Create a script that searches for a specific string within a file or directory recursively.


read -p "Enter a string to search: " search_str

read -p "enter file/directory path: " path

if [ ! -e "$path" ]; then
	echo "Path does not exist"
	exit 1
fi

if [ -f "$path" ]; then
	grep -n "$search_str" "$path"
fi

if [ -d "$path" ]; then
	grep -rn "$search_str" "$path"
fi	
