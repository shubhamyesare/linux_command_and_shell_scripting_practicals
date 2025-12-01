#!/bin/bash
#Develop a script that compares two strings provided as arguments and indicates if they are equal or different.
if [ $# -ne 2 ]; then
	echo "Usage: $0 string1 string2"
	exit 1
fi

str1="$1"
str2="$2"
if [ "$str1" = "$str2" ]; then
	echo "Strings are equals"
else
	echo "String are not equal"
fi
