#!/bin/bash

read -r -p "Enter file path: " file

if [[ -f "$file" ]]; then
	echo "File exists"
else
	echo "File not found"
fi

