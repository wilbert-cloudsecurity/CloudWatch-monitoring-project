#!/bin/bash
LOG_FILE="/var/log/security-lab.log"
echo "Iniciando simulación... [CTRL+C] para detener."
while true
do
  EVENT=$(( $RANDOM % 4 + 1 ))
  TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")
  case $EVENT in
    1) echo "$TIMESTAMP - INFO: User 'admin' logged in successfully." | sudo tee -a $LOG_FILE ;;
    2) echo "$TIMESTAMP - ERROR: Unauthorized access attempt from IP 192.168.$(( $RANDOM % 255 )).$(( $RANDOM % 255 ))" | sudo tee -a $LOG_FILE ;;
    3) echo "$TIMESTAMP - WARNING: Disk space at 85% on /dev/xvda1" | sudo tee -a $LOG_FILE ;;
    4) echo "$TIMESTAMP - INFO: Health check passed." | sudo tee -a $LOG_FILE ;;
  esac
  sleep 5
done
