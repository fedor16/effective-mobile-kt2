#!/bin/bash

LOG_FILE="/var/log/monitoring.log"
PID_FILE="/tmp/test_process.pid"
URL="https://test.com/monitoring/test/api"

CURRENT_PID=$(pgrep -f "test.sh" | head -n 1)

if [ -z "$CURRENT_PID" ]; then
    exit 0
fi
)
if [ -f "$PID_FILE" ]; then
    SAVED_PID=$(cat "$PID_FILE")
    if [ "$CURRENT_PID" != "$SAVED_PID" ]; then
        echo "$(date '+%Y-%m-%d %H:%M:%S') - Process test was restarted" >> "$LOG_FILE"
    fi
fi

echo "$CURRENT_PID" > "$PID_FILE"

HTTP_STATUS=$(curl -s -o /dev/null -w "%{http_code}" --connect-timeout 5 -m 10 "$URL")

if [ "$HTTP_STATUS" == "000" ] || [ "$HTTP_STATUS" -ge 400 ]; then
    echo "$(date '+%Y-%m-%d %H:%M:%S') - API is unreachable (HTTP: $HTTP_STATUS)" >> "$LOG_FILE"
fi
