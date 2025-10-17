#!/bin/bash
# monitor.sh - Logs uptime, memory usage, and disk usage






LOGFILE="/home/developers/Lab_5_workspace/logs/system.log"
DATE=$(date +"%Y-%m-%d %H:%M:%S")

{
    echo "==========================================="
    echo "System Monitor Log - $DATE"
    echo "-------------------------------------------"
    
    echo "Uptime:"
    uptime
    echo

    echo "Memory Usage:"
    free -h
    echo

    echo "Disk Usage:"
    df -h
    echo "==========================================="
    echo
} >> "$LOGFILE"

