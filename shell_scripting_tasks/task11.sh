#!/bin/bash

read -r -p "Enter log file path; " logfile

if [[ ! -f "$logfile" ]]; then
	echo "Error: File not found"
	exit 1
fi

if [[ ! -r "$logfile" ]]; then
	echo "Error: Permission denied"
	exit 1
fi

echo "Top 5 IP addresses: "

grep -oE '([0-9]{1,3}\.){3}[0-9]{1,3}' "$logfile" |
	sort |
	uniq -c |
	sort -nr |
	head -n 5

failed=$(grep -icE 'Failed password|Failed login|authentication failure' "$logfile")

echo "Failure login attempts: $failed"
