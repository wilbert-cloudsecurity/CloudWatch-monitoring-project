# Deployment Guide

## 1. Install CloudWatch Agent
Run the following command on your Amazon Linux 2023 instance:
`sudo dnf install amazon-cloudwatch-agent -y`

## 2. Prepare Log Environment
`sudo touch /var/log/security-lab.log`
`sudo chmod 644 /var/log/security-lab.log`

## 3. Initialize the Agent
Use the configuration file provided in the `/config` folder:
`sudo /opt/aws/amazon-cloudwatch-agent/bin/amazon-cloudwatch-agent-ctl -a fetch-config -m ec2 -s -c file:../config/amazon-cloudwatch-agent.json`
