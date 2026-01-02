#!/bin/bash

if [ $# -ne 2 ]; then
  echo "Usage: $0 <path_to_logs> <days>"
  exit 1
fi

LOG_DIR=$1
DAYS=$2

if [ ! -d "$LOG_DIR" ]; then
  echo "Error: Directory does not exist"
  exit 1
fi

FILES=$(find "$LOG_DIR" -type f -name "*.log" -mtime +$DAYS)

if [ -z "$FILES" ]; then
  echo "No log files found."
  exit 0
fi

echo "Files to delete:"
echo "$FILES"

read -p "Delete these files? (y/n): " CONFIRM

if [ "$CONFIRM" = "y" ]; then
  echo "$FILES" | xargs rm -f
  echo "Deleted."
else
  echo "Cancelled."
fi
