#!/bin/bash
#29 Nov 2025
#check the directory if availabe if not create

dir=/home/admin/nov-2025/bash_script/directory_testing

if [ -d $dir ]; then
	echo "Directory present"
else
	mkdir -p $dir
	echo "New directory created"
fi
