#!/bin/bash
set -e
trap 'echo "Error on line $LINENO"; exit 1' ERR

if [ -f "/var/log/syslog" ]; then
  LOG_FILE="/var/log/syslog"
else
  LOG_FILE="/var/log/messages"
fi

OUTPUT_FILE="/home/$USER/log_alerts_$(date +%Y%m%d_%H%M%S).txt"
ALERT_KEYWORDS="error|fail|critical|warning"

grep -iE "$ALERT_KEYWORDS" "$LOG_FILE" | tail -n 50 > "$OUTPUT_FILE" || true

if [ -s "$OUTPUT_FILE" ]; then
  echo "Issues found! Check $OUTPUT_FILE"
else
  echo "No critical log entries found."
  rm -f "$OUTPUT_FILE"
fi
