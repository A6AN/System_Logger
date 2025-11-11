#!/bin/bash

# ===========================================
# Daily System Logger Script
# Name: Ayan Pande
# Roll No: 590028682
# ===========================================

# 1. Directories
LOG_DIR="$HOME/daily_logs"
ARCHIVE_DIR="$LOG_DIR/archive"

# Create directories if they do not exist
mkdir -p "$LOG_DIR" "$ARCHIVE_DIR"

# 2. Log File (named by current date)
LOG_FILE="$LOG_DIR/log_$(date +%Y-%m-%d).txt"

# 3. Write system information to log file
{
    echo "------------------------------------------"
    echo "   Daily System Report - $(date)"
    echo "   User: $(whoami)"
    echo "------------------------------------------"
    echo
    echo "[ Uptime ]"
    uptime
    echo
    echo "[ Top 5 CPU Processes ]"
    ps aux | sort -nrk 3,3 | head -n 6
    echo
    echo "[ Disk Usage ]"
    df -h
} > "$LOG_FILE"

echo "Log created at: $LOG_FILE"

# 4. Move logs older than 7 days into archive folder
find "$LOG_DIR" -name "log_*.txt" -mtime +7 -exec mv {} "$ARCHIVE_DIR" \;

# 5. If today is Sunday, create weekly archive (.tar.gz)
if [ "$(date +%u)" -eq 7 ]; then
    WEEKLY_FILE="$ARCHIVE_DIR/weeklylogs_$(date +%Y-%m-%d).tar.gz"
    tar -czf "$WEEKLY_FILE" -C "$ARCHIVE_DIR" .
    echo "Weekly archive created: $WEEKLY_FILE"
fi

