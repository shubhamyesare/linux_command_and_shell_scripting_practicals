#!/bin/bash
#date 23rd Nov 2025
#Maintainer "DIM-Shubham"
#Creating a new directory and new file in /tmp location
path=/tmp/lab2/testing/
filename=lab2.txt
mkdir -p $path
touch $path$filepath

echo "Adding new content" >> $path$filename

echo "directory and file created"

cat $path$filename
