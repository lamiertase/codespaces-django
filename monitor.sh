#!/bin/bash

USERNAME="ecombe69"
URL="https://snapchat.com"
LOG="${USERNAME}_security.log"

while true; do
    echo "------------------------" | tee -a "$LOG"
    date | tee -a "$LOG"

    STATUS=$(curl -s -o /dev/null -w "%{http_code}" "$URL")

    echo "Website Status: $STATUS" | tee -a "$LOG"
    echo "Account: $USERNAME" | tee -a "$LOG"
    echo "Security events must be verified through Snapchat." | tee -a "$LOG"

    sleep 60
done
