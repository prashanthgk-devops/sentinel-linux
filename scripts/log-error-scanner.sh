#!/bin/bash

echo "I am Prashanth G K "

LOG_URL="$1"

echo "Scanning $LOG_URL for errors..."
curl -s "$LOG_URL" | grep -i -n "error"

