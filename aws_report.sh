#My new project in devops 
#Created on 21st April 2026


!#/bin/bash

set -x

#AWS S3 Bucket
echo 'Printing S3 buckets'
aws s3 ls >> aws_daily_report.txt

#AWS EC2 Instances
echo 'Printing EC2 Instances'
aws ec2 describe-instances | grep InstanceId >> aws_daily_report.txt 

#AWS Lambda Functions
echo 'Printing Lambda Functions'
aws lambda list-functions >> aws_daily_report.txt

#AWS IAM Users
echo 'Printing IAM Users'
aws iam list-users >> aws_daily_report.txt

