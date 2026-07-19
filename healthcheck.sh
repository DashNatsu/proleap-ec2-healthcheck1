#!/bin/bash

echo "=============================================="
echo "         LINUX SYSTEM HEALTH CHECK"
echo "=============================================="

echo
echo "Date:"
date

echo
echo "Hostname:"
hostname

echo
echo "Current User:"
whoami

echo
echo "Operating System:"
if [ -f /etc/os-release ]; then
    grep PRETTY_NAME /etc/os-release | cut -d= -f2 | tr -d '"'
else
    uname -o
fi

echo
echo "Kernel Version:"
uname -r

echo
echo "System Uptime:"
uptime -p

echo
echo "CPU Load Average:"
uptime | awk -F'load average:' '{print $2}'

echo
echo "Memory Usage:"
free -h

echo
echo "Disk Usage:"
df -h

echo
echo "IP Address:"
hostname -I

echo
echo "=============================================="
echo "Top 5 Memory Consuming Processes"
echo "=============================================="
ps -eo pid,user,%mem,%cpu,comm --sort=-%mem | head -6

echo
echo "=============================================="
echo "Running Services"
echo "=============================================="
systemctl list-units --type=service --state=running --no-pager

echo
echo "=============================================="
echo "Failed Services"
echo "=============================================="
systemctl --failed --no-pager

echo
echo "=============================================="
echo "Listening Ports"
echo "=============================================="
ss -tuln

echo
echo "=============================================="
echo "Health Check Completed"
echo "=============================================="

DISK_USAGE=$(df / | awk 'NR==2 {gsub("%",""); print $5}')

echo "Disk Usage: ${DISK_USAGE}%"

if [ "$DISK_USAGE" -lt 80 ]; then
    echo "Disk Status: Normal"
elif [ "$DISK_USAGE" -lt 90 ]; then
    echo "Disk Status: Warning"
else
    echo "Disk Status: Critical"
fi
