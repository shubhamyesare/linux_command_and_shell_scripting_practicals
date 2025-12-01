#!/bin/bash
#27 nov 2025
#Write a script that creates a new directory, then creates three empty files inside it, and finally lists the contents of the directory.

read -p "Enter directory name: " dirname

mkdir -p "$dirname"
echo "$dirname created successfully"

touch "$dirname/file1.txt" "$dirname/file2.txt" "$dirname/file3.txt"
echo "File created successfully inside $dirname"

echo "Listing contents of file:"
ls -l "$dirname"
