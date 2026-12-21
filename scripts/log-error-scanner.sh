#!/bin/bash

echo "I am Prashanth G K "

LOG_URL="$1"

echo "Scanning $LOG_URL for errors..."
if [ -z "${1:-}" ]; then
  echo "Usage: $0 <url>"
  exit 1
fi
curl -s "$LOG_URL" | grep -i -n "error"

