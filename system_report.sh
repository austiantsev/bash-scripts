#!/bin/bash

CPUS=$(top -bn1 | grep "Cpu(s)" | awk {'print 100 - $8'})
echo "CPU Usage: $CPUS"

MEMORY_USED=$(free -h | awk 'NR == 2 {print $3}' )
echo "Used RAM: $MEMORY_USED"

MEMORY_FREE=$(free -h | awk 'NR == 2 {print $4}' )
echo "Free RAM: $MEMORY_FREE"

UP=$(uptime | awk {'print $1'})
echo "Uptime: $UP" 
