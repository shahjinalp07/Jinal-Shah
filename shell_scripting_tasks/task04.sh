#!/bin/bash

read -r -p "Enter a number: " num

if ! [[ "$num"=~^-?[0-9]+$ ]]; then
	echo "Error: Please enter an integer"
	exit 1
fi

if [[ "{num:-1}"=~[02468] ]]; then
	echo "Even"
else
	echo "Odd"
fi
