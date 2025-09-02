#!/bin/bash
# ==========================================================
# Script Name   : template.sh
# Description   : Reusable Bash script template with logging,
#                 error handling, and comments.
# Author        : Your Name
# Date          : $(date +%Y-%m-%d)
# Usage         : ./template.sh [options]
# ==========================================================

# === CONFIGURATION ===
LOG_FILE="/tmp/template.log"

# === FUNCTIONS ===
# Logging function
log() {
    local LEVEL="$1"
    shift
    echo "$(date +'%Y-%m-%d %H:%M:%S') [$LEVEL] $*" | tee -a "$LOG_FILE"
}

# Error handling
handle_error() {
    log "ERROR" "Line $1: Command failed."
    exit 1
}
trap 'handle_error $LINENO' ERR

# === MAIN SCRIPT ===
log "INFO" "Script started"

# Example variable
FILE="/etc/passwd"

# Check if file exists
if [ -f "$FILE" ]; then
    log "INFO" "File $FILE exists."
else
    log "WARN" "File $FILE not found!"
fi

# Example loop
for i in {1..3}; do
    log "INFO" "Iteration $i"
done

log "INFO" "Script completed successfully"
exit 0
