#!/bin/bash
# timesheet.sh - Collects work info and logs it in two locations

# === CONFIGURATION ===

LOGFILE1="/home/developers/Lab_5_workspace/logs/timesheet.log"


LOGFILE2="/home/developers/Lab_5_workspace/data/timesheet.log"
DATE=$(date +"%Y-%m-%d %H:%M:%S")

# === PROMPTS ===
read -p "First Name: " fname
read -p "Last Name: " lname
read -p "Number of Hours Worked: " hours
read -p "Description of Work: " description

# === ENSURE LOG DIRECTORIES EXIST ===
mkdir -p "$(dirname "$LOGFILE1")"
mkdir -p "$(dirname "$LOGFILE2")"

# === APPEND TO BOTH LOG FILES ===
{
    echo "==========================================="
    echo "Timesheet Entry - $DATE"
    echo "Name: $fname $lname"
    echo "Hours Worked: $hours"
    echo "Description: $description"
    echo "==========================================="
    echo
} | tee -a "$LOGFILE1" >> "$LOGFILE2"


echo "Timesheet entry added to both logs."

