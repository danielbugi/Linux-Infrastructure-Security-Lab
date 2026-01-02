#!/bin/bash

LOG_FILE="./logs/system/auth.log"
ALERT_LOG="./alerts/alerts.log"

mkdir -p alerts

tail -Fn0 "$LOG_FILE" | while read line; do
  if echo "$line" | grep -q "FAILED LOGIN"; then
    echo "[ALERT] $(date) Suspicious login detected: $line" | tee -a "$ALERT_LOG"
  fi
done
