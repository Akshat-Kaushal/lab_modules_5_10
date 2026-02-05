#!/bin/bash

if [ "$#" -ne 1 ]; then
  echo "Error: Please provide exactly one log file."
  echo "Usage: ./logsummary.sh <logfile>"
  exit 1
fi

logfile="$1"

if [ ! -e "$logfile" ]; then
  echo "Error: File '$logfile' does not exist."
  exit 1
fi

if [ ! -f "$logfile" ]; then
  echo "Error: '$logfile' is not a regular file."
  exit 1
fi

if [ ! -r "$logfile" ]; then
  echo "Error: File '$logfile' is not readable."
  exit 1
fi

total=$(wc -l < "$logfile")
info=$(grep -c " INFO " "$logfile")
warning=$(grep -c " WARNING " "$logfile")
error=$(grep -c " ERROR " "$logfile")

recent_error=$(grep " ERROR " "$logfile" | tail -n 1)
if [ -z "$recent_error" ]; then
  recent_error="No ERROR messages found."
fi

date_str=$(date +%Y-%m-%d)
report="logsummary_${date_str}.txt"

{
  echo "Log Summary Report - $date_str"
  echo "Log file: $logfile"
  echo "-----------------------------------"
  echo "Total log entries: $total"
  echo "INFO count: $info"
  echo "WARNING count: $warning"
  echo "ERROR count: $error"
  echo "-----------------------------------"
  echo "Most recent ERROR:"
  echo "$recent_error"
} > "$report"

echo "Total log entries: $total"
echo "INFO: $info | WARNING: $warning | ERROR: $error"
echo "Most recent ERROR: $recent_error"
echo "Report generated: $report"
