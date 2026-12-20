#!/bin/bash


##########################
# Author : Prashant G K 
# Date : 2024-12-20
# version : 1.0
# Description : Checks Linux processes and alerts if root disk usage exceeds threshold
#########################

# AWS S3
# AWS EC2
# AWS Lambda
# AWS IAM users

set -exuo pipefail

DISK_LIMIT=80

echo "list of processes running on the system"
ps -ef

echo "list of processes running on the system with specific processor name"
ps -ef | grep "systemd"

echo "list of processes running on the system with specific processor ID"
ps -ef | grep "systemd" | awk '{print $2}'

echo "list of processes running on the system with specific processor ID and memory usage"
ps -ef | grep "systemd" | awk '{print $2, $4}'

echo "list of processes running on the system with specific user name"
ps -ef | grep "user_name"


df -h

# IF statement to check disk usage and alert if it exceeds the limit

DISK_USED=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

if [ "$DISK_USED" -gt "$DISK_LIMIT" ]; then
    echo "Alert: Disk usage is above the limit of $DISK_LIMIT%"
fi

# IF ELSE statement to check if a is grater than b and print the result

a=4
b=10

if (( $a > $b ))
 then
    echo "$a is greater than $b"
else
    echo "$a is less than $b"
fi

# FOR LOOP statement to print numbers from 1 to 10
for i in {1..10}; do
    echo $i;
done

for (( i=1; i<=10; i++ )); do
    echo $i
done

