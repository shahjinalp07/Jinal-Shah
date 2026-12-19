#!/bin/bash

report="report_$(date +%F).txt"

if ! { : > "$report"; } 2>/dev/null; then
	echo "Error: Permission denied"
	exit 1
fi

{
	echo "======================SYSTEM HEALTH REPORT======================"
	echo "Date: $(date)"
	echo "Hostname: $(hostname)"

	echo
	echo "---------------------CPU Usage----------------------------------"
	LC_ALL=C top -bn2 -d 1 | grep "Cpu(s)" | tail -n 1

	echo 
	echo "---------------------Memory Usage------------------------------"
	free -h

	echo 
	echo "--------------------Uptime-------------------------------------"
	uptime

	echo
	echo "================================================================"

} > "$report"

echo "Report generated: $report"

