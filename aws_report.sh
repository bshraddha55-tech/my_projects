#My new project in devops 
#Created on 21st April 2026


#!/bin/bash

dt=`date +%d-%m-%Y` >> /home/ubuntu/my_projects/aws_daily_report.txtws_daily_report.txt

echo 'run date is' $dt >> /home/ubuntu/my_projects/aws_daily_report.txtws_daily_report.txt 

set -x

#AWS S3 Bucket
echo 'Printing S3 buckets'
aws s3 ls >> /home/ubuntu/my_projects/aws_daily_report.txt

#AWS EC2 Instances
echo 'Printing EC2 Instances'
aws ec2 describe-instances | grep InstanceId >> /home/ubuntu/my_projects/aws_daily_report.txt 

#AWS Lambda Functions
echo 'Printing Lambda Functions'
aws lambda list-functions >> /home/ubuntu/my_projects/aws_daily_report.txt

#AWS IAM Users
echo 'Printing IAM Users'
aws iam list-users >> /home/ubuntu/my_projects/aws_daily_report.txt

