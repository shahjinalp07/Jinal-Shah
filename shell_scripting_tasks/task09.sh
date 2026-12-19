#!/bin/bash

target=$((RANDOM % 50 + 1))

while true; do
	read -r -p "Guess a number (1-50):" guess || exit 0

	if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
		echo "Error: Please enter a number"
		continue
	fi

	guess=$((10#$guess))

	if (( guess == target)); then
		echo "Correct!"
		break
	elif (( guess > target)); then
		echo "Too high"
	else 
		echo "Too low"
	fi
done
