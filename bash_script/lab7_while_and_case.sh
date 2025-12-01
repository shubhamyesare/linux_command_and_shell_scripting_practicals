#!/bin/bash
#29 nov 2025
#Arithmatic operations
while true
do
	read -p "Enter 1st number: " a
	read -p "Enter 2nd number: " b

	echo "Choose operation:"
	echo "1. Addition"
	echo "2. Subtraction"
	echo "3. Multiplication"
	echo "4. Division"
	echo "5. Exit"

	read -p "Choice: " choice

	case $choice in
		1)
			echo "Result: $((a + b))"
			;;
		2)
			echo "Result: $((a - b))"
			;;
		3)
			echo "Result: $((a * b))"
			;;
		4)
			if [ $b -eq 0 ]; then
				echo "Error: Divison by zero not allowed"
			else
				echo "Result: $((a / b))"
			fi
			;;
		5)
			echo "Exiting...."
			exit 0
			;;
		*)
			echo "Invalid Choice"
			;;
	esac
done

