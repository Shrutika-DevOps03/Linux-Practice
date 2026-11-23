## Simple Alert

#!/bin/bash
# Alert if critical errors are found in the log

LOGFILE="/var/log/syslog"
PATTERN="critical|fatal|panic"

count=$(grep -icE "$PATTERN" "$LOGFILE")

if [ "$count" -gt 0 ]; then
    echo "ALERT: $count critical entries found in $LOGFILE"
    grep -iE "$PATTERN" "$LOGFILE" | tail -5
else
    echo "OK: No critical errors found"
fi
