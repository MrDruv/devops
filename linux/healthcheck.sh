#!/bin/bash
# simple linux health health checkup script

echo "==================================="
echo "        System Health Report       "
echo "==================================="
echo "Date: $(date)"
echo "Hostname: $(hostname)"
echo "Uptime: $(uptime)"
echo "-----------------------------------"

# Memory usage
echo "Memory Usage:"
free -h

# Disk Usage
echo "-----------------------------------"
df -h --total | grep -E 'Filesystem|total'
echo "-----------------------------------"

# Top space Hogs (current directory)
echo "Top 5 CPU consuming processes"
ps aux --sort=-%cpu | head -n 6
echo "-----------------------------------"


# Logs Check (last 5 errors/warnings)
echo "Recent System Log Errors (Last 5):"
LOG_ERRORS=$(grep -iE "error|fail|warn" /var/log/syslog 2>/dev/null | tail -n 5)

if [ -z "$LOG_ERRORS" ]; then
    echo "No errors found"
else 
    echo "$LOG_ERRORS"
fi
echo "-----------------------------------"

