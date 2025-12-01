#!/bin/bash
#Print lines from data.txt that contain a specific pattern, and then print a custom message for each matched line.
echo "Enter the pattern to search: "
read pattern

grep "$pattern" data.txt | while read line; do
    echo "Matched: $line --> This line contains your pattern."
done

