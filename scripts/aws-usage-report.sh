#!/bin/bash

#Author : Prashanth G K
#date : 2024-12-20


# version : 1.0

# This script checks AWS resource usage and generates a report for S3 buckets, EC2 instances, Lambda functions, and IAM users.

#AWS S3 
#AWS EC2
#AWS Lambda
#AWS IAM users

set -euo pipefail

echo "AWS Resource Usage Report"
echo "Date: $(date)"
echo ""

# Pre-flight check: verify AWS CLI credentials exist before calling APIs
if ! aws sts get-caller-identity >/dev/null 2>&1; then
  echo "[INFO] AWS credentials are not configured yet."
  echo "Run 'aws configure' to connect your AWS account and re-run this script."
  exit 0
fi

echo "S3 Buckets"
#resoucetrack.txt is used as a plain-text output file to store the list of S3 buckets returned by aws s3 ls
aws s3 ls > resourcetrack
echo ""

echo "EC2 Instances"
aws ec2 describe-instances \
  --query 'Reservations[].Instances[].InstanceId' \
  --output table
echo ""

echo "Lambda Functions" >> resourcetrack
aws lambda list-functions \
  --query 'Functions[].[FunctionName,Runtime]' \
  --output table >> resourcetrack
echo "" >> resourcetrack


# First block: Runs aws iam list-users and prints the heading and table directly on your terminal screen

echo "IAM Users"
aws iam list-users \
  --query 'Users[].[UserName,CreateDate]' \
  --output table

# Second block: Runs aws iam list-users a second time and appends (>>) the heading,table and blank line into resourcetrack(without printing to the screen again).

echo "IAM Users" | tee -a "$REPORT_FILE"
aws iam list-users \
  --query 'Users[].[UserName,CreateDate]' \
  --output table | tee -a "$REPORT_FILE"


