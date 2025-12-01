#!/bin/bash
#Write a script that counts the number of words, lines, and characters in a given text file.

read -p "Enter file name: " file
if  [ ! -e "$file" ]; then
	echo "File '$file' not exist"
else
	echo -n "Number of words in file '$file': "
        cat "$file" | wc -w
        echo -n "Number of line in file '$file': "
        cat "$file" | wc -l
        echo -n "Number of character in file '$file': "
        cat "$file" | wc -m
fi
