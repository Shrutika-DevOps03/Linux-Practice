## Complete Alert Script (Threshold + Report + Log)

#!/bin/bash
# Usage: ./log_alert.sh [logfile] [threshold]
# Example: ./log_alert.sh /var/log/syslog 5

LOGFILE="${1:-/var/log/syslog}"
THRESHOLD="${2:-5}"
PATTERN="critical|fatal|panic|out of memory"
REPORT="$HOME/log_alerts.log"

# --- Validate ---
if [ ! -f "$LOGFILE" ]; then
    echo "Error: $LOGFILE not found"
    echo "Tip: try 'journalctl -p err' on systemd-only systems"
    exit 1
fi

if [ ! -r "$LOGFILE" ]; then
    echo "Error: Cannot read $LOGFILE (try running with sudo)"
    exit 1
fi

if ! [[ "$THRESHOLD" =~ ^[0-9]+$ ]]; then
    echo "Error: Threshold must be a number"
    exit 1
fi

# --- Analyze ---
total_errors=$(grep -ic "error" "$LOGFILE")
critical_count=$(grep -icE "$PATTERN" "$LOGFILE")
now=$(date +"%Y-%m-%d %H:%M:%S")

echo "========== LOG ANALYSIS =========="
echo "Time:     $now"
echo "Log file: $LOGFILE"
echo "Errors:   $total_errors"
echo "Critical: $critical_count (threshold: $THRESHOLD)"
echo ""

# --- Alert ---
if [ "$critical_count" -ge "$THRESHOLD" ]; then
    echo "🚨 ALERT: Critical errors at or above threshold!"
    echo ""
    echo "Most recent critical entries:"
    grep -iE "$PATTERN" "$LOGFILE" | tail -5 | awk '{print "  " $0}'

    # Record the alert
    echo "[$now] ALERT: $critical_count critical entries in $LOGFILE" >> "$REPORT"
    echo ""
    echo "Alert recorded in $REPORT"
    exit 2
elif [ "$critical_count" -gt 0 ]; then
    echo "⚠️  WARNING: $critical_count critical entries (below threshold)"
    exit 1
else
    echo "✅ OK: No critical errors"
    exit 0
fi
