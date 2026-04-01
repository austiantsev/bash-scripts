#!/bin/bash

USAGE=$(df -h / | awk 'NR==2 {print $5}' | tr -d '%')

if [ $USAGE -gt 90 ]; then
    echo "Disk is almost full ($USAGE%)"

else 
    echo "Disk usage is OK ($USAGE%)"
fi