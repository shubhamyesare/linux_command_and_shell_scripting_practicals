#!/bin/bash
#Write a script that lists all currently running processes and their PIDs.

echo "List of Currently running process:  "
echo "-------------------------------------------"
ps -e -o pid,cmd
