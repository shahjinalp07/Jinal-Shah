#!/bin/bash

read -r -p "Enter process name: " process

if [[ -z "$process" ]]; then
	echo "Error: Process name required"
	exit 1
fi

while pgrep -x -- "$process" > /dev/null; do
	sleep 2
done

echo "Process $process has stopped!"
