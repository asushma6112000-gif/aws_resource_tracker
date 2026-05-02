#!/bin/bash

####################################################
# Script Name   : aws-resource-tracker.sh
# Author        : Sushma
# Date          : 2026-05-02
# Version       : 1.0
# Description   : Lists basic AWS resources like
#                 S3, EC2, Lambda, IAM users
####################################################

echo "===================================="
echo "     AWS RESOURCE CHECKER REPORT    "
echo "===================================="

REGION="ap-south-1"

echo ""
echo "S3 BUCKETS"
aws s3 ls --region $REGION

echo ""
echo "EC2 INSTANCES"
aws ec2 describe-instances \
--region $REGION \
--output table

echo ""
echo "LAMBDA FUNCTIONS"
aws lambda list-functions \
--region $REGION \
--output table

echo ""
echo "IAM USERS"
aws iam list-users \
--output table

echo ""
echo "===================================="
echo "        REPORT COMPLETED            "
echo "===================================="
