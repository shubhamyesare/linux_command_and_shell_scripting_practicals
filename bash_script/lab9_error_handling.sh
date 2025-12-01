#!/bin/bash
#30 nov 2025
#Maintanier Shubham Yesare
#This script will handle the error while creating the directory

dir_path=/tmp/dim-von
set -e
cd /tmp
mkdir $dir_path
cd $dir_path || { echo "failed to cd"; exit 1; }
echo "directory location changed"
