#!/bin/bash

read -r -p "Enter directory:" dir

if [[ ! -d "$dir" ]]; then
	echo "Error: Directory does not exist"
	exit 1
fi

if [[ ! -r "$dir" || ! -x "$dir" ]]; then 
	echo "Error: Permission denied"
	exit 1
fi

if size=$(du -sh -- "$dir" 2>/dev/null); then
	echo "$size" | cut -f1
else
	echo "Error: Unable to calculate directory size"
	exit 1
fi
