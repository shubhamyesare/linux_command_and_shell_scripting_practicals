#!/bin/bash
#Create a script that takes a process ID as an argument and attempts to terminate that process.
if [ $# -ne 1 ]; then
	echo "Error: No argument pass"
	exit 1
fi

PID="$1"

if ps -p "$PID" > /dev/null 2>&1; then
	echo "Process with PID '$PID' found. Attempting to terminate..."
	sudo kill -9 "$PID"

	if [ $? -eq 0 ]; then
		echo "Process '$PID' terminatted successfully"
	else
		echo "failed to terminate process '$PID'"
	fi
else
	echo "No process found with PID '$PID'"
fi

