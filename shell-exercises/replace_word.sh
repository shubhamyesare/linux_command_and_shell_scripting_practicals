#!/bin/bash
#Write a script to replace all occurrences of one word with another throughout data.txt.
echo "Enter the word to replace: "
read old

echo "Enter the new word: "
read new

sed -i "s/$old/$new/g" data.txt

echo "All occurrences of '$old' replaced with '$new' in data.txt"
