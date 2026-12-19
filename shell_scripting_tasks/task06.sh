#!/bin/bash

read -r -p "Enter a string or number: " input

input="${input,,}"
reverse=$(printf '%s' "$input" | rev)

if [[ "$input" == "$reverse" ]]; then
	echo "Palindrome"
else
	echo "Not a Palindrome"
fi
