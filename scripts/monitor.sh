#!/bin/bash

# Linux Server Health Monitor

LOG_FILE="$HOME/server-monitor/logs/server.log"

DATE=$(date '+%Y-%m-%d %H:%M:%S')
HOST=$(hostname)
UPTIME=$(uptime -p)

# Memory usage percentage
MEMORY=$(free | awk '/Mem:/ {
    printf "%.0f", ($3/$2)*100
}')

# Disk usage percentage
DISK=$(df -P / | awk 'NR==2 {
    gsub("%","",$5);
    print $5
}')

# System load average (1 minute)
CPU_LOAD=$(awk '{print $1}' /proc/loadavg)

# Display server information
echo "================================"
echo "SERVER HEALTH REPORT"
echo "================================"

echo "Date: $DATE"
echo "Server: $HOST"
echo "Uptime: $UPTIME"
echo "CPU Load: $CPU_LOAD"
echo "Memory Usage: $MEMORY%"
echo "Disk Usage: $DISK%"

# Check memory
if [ "$MEMORY" -ge 80 ]; then
    echo "WARNING: High memory usage!"
else
    echo "Memory Status: NORMAL"
fi

# Check disk
if [ "$DISK" -ge 80 ]; then
    echo "WARNING: High disk usage!"
else
    echo "Disk Status: NORMAL"
fi

echo "================================"

# Save report to log file
{
    echo "[$DATE] Host=$HOST CPU_Load=$CPU_LOAD Memory=$MEMORY% Disk=$DISK%"
} >> "$LOG_FILE"
