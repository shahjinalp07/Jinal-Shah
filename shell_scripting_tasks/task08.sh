#!/bin/bash

read -r -p "Enter directory path: " dir

if [[ ! -d "$dir" ]]; then
	echo "Error: Directory not found"
	exit 1
fi

for file in "$dir"/*; do
	[[ -f "$file" ]] || continue

	filename=$(basename "$file")

	if [[ "$filename" == *.* ]]; then
		extension="${filename##*.}"
	else
		extension="no_extension"
	fi

	mkdir -p -- "$dir/$extension"
	mv -n -- "$file" "$dir/$extension/"

done

echo "Files organized succesfully"
