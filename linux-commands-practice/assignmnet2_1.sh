#!/bin/bash
#Find how many times a word and each match should be on newline.
read -p "Enter word: " word
echo "matches found: "
grep -o "$word" fruits.txt
echo "total Count: "
grep -o "$word" fruits.txt | wc -l
