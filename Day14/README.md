# Day 14: Master Log Analysis and Error Alerts

**Time Spent:** 
**Difficulty:** ⭐⭐⭐⭐ Intermediate-Advanced

## Today's Learning
- Read the system log file (`/var/log/syslog`)
- Count error entries with `grep` and `wc`
- Extract timestamps and error messages
- Create a script that alerts on critical errors

## Reading the System Log

### Where Are the Logs?
```bash
/var/log/syslog        # General system log (Debian/Ubuntu)
/var/log/messages      # General system log (RHEL/CentOS/Fedora)
/var/log/auth.log      # Login and authentication events (Debian/Ubuntu)
/var/log/kern.log      # Kernel messages

# No syslog file? Many modern systems use journald instead:
journalctl -n 50                   # Last 50 entries
journalctl -p err -n 50            # Last 50 errors
journalctl --since "1 hour ago"    # Recent entries
```

### Permissions
```bash
ls -l /var/log/syslog              # Check owner and permissions
sudo less /var/log/syslog          # Use sudo if "Permission denied"
```

### Basic Reading Commands
```bash
sudo head -n 20 /var/log/syslog    # First 20 lines
sudo tail -n 20 /var/log/syslog    # Last 20 lines
sudo tail -f /var/log/syslog       # Follow live (Ctrl+C to stop)
sudo less /var/log/syslog          # Scroll (/ to search, q to quit)
```

### Log Line Structure
```
Sep 28 10:15:32 myhost sshd[1234]: error: Failed password for root
│               │      │          │
│               │      │          └─ Message
│               │      └─ Program[PID]
│               └─ Hostname
└─ Timestamp (month day time)
```

## Count Error Entries

### grep + wc
```bash
sudo grep -i "error" /var/log/syslog | wc -l      # Count with pipe
sudo grep -ic "error" /var/log/syslog              # Same, using -c
sudo grep -ic "warning" /var/log/syslog            # Count warnings
sudo grep -iE "error|critical|fatal" /var/log/syslog | wc -l   # Several levels
```

### Count by Severity
```bash
for level in error warning critical fatal; do
    count=$(sudo grep -ic "$level" /var/log/syslog)
    echo "$level: $count"
done
```

### Count Today's Errors Only
```bash
today=$(date +"%b %e")             # Example: "Sep 28" (%e pads day with a space)
sudo grep "^$today" /var/log/syslog | grep -ic "error"
```

## Extract Timestamps and Errors

### Show Timestamp + Message
```bash
# Whole line (timestamp is at the start)
sudo grep -i "error" /var/log/syslog | head -10

# Only the timestamp (first 3 fields)
sudo grep -i "error" /var/log/syslog | awk '{print $1, $2, $3}'

# Timestamp + the message after the program name
sudo grep -i "error" /var/log/syslog | awk '{ts=$1" "$2" "$3; $1=$2=$3=$4=""; print ts " |" $0}'

# Only the hour of each error
sudo grep -i "error" /var/log/syslog | awk '{print substr($3,1,2)}'
```

### Which Programs Cause the Most Errors?
```bash
sudo grep -i "error" /var/log/syslog | awk '{print $5}' | sort | uniq -c | sort -rn | head -5
```

### Errors per Hour
```bash
sudo grep -i "error" /var/log/syslog | awk '{print substr($3,1,2)":00"}' | sort | uniq -c
```

### Save Results to a File
```bash
sudo grep -i "error" /var/log/syslog > ~/errors_found.txt
sudo grep -i "error" /var/log/syslog | awk '{print $1, $2, $3}' >> ~/error_times.txt
```

## Alert Script for Critical Errors

### Script 1: Simple Alert
```bash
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
```

### Script 2: Complete Alert Script (Threshold + Report + Log)
```bash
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
```

### Script 3: Practice Version (Safe Test Log)
```bash
# Create a fake log so you don't depend on real system logs
cat > ~/test_syslog << 'EOF'
Sep 28 10:15:32 host app[101]: INFO: Service started
Sep 28 10:15:45 host app[101]: error: Database connection failed
Sep 28 10:16:10 host app[102]: WARNING: Memory usage high
Sep 28 10:16:22 host kernel: critical: Disk failure on /dev/sda
Sep 28 10:16:45 host app[101]: error: File not found
Sep 28 10:17:00 host kernel: fatal: Kernel panic detected
Sep 28 10:17:15 host app[103]: INFO: Backup complete
Sep 28 10:18:30 host app[101]: error: Network timeout
EOF

chmod +x ~/log_alert.sh
~/log_alert.sh ~/test_syslog 2
```

## Practice Commands

### Step-by-Step
```bash
# 1. Does the log exist? Can you read it?
ls -l /var/log/syslog

# 2. Look at it
sudo tail -n 20 /var/log/syslog

# 3. Count errors
sudo grep -ic "error" /var/log/syslog

# 4. Extract timestamps
sudo grep -i "error" /var/log/syslog | awk '{print $1, $2, $3}' | head -10

# 5. Top error sources
sudo grep -i "error" /var/log/syslog | awk '{print $5}' | sort | uniq -c | sort -rn | head -5

# 6. Run the alert script on your test log
~/log_alert.sh ~/test_syslog 2
echo "Exit code: $?"
```

### Run It Automatically (Preview of Cron)
```bash
# Edit your schedule: crontab -e
# Run every 10 minutes and save output:
*/10 * * * * /home/youruser/log_alert.sh /var/log/syslog 5 >> /home/youruser/alert_output.log 2>&1
```

## Key Takeaways

**Log Reading:**
- `/var/log/syslog` (Debian/Ubuntu) or `/var/log/messages` (RHEL family)
- Use `sudo` when permission is denied
- `tail -f` follows a log live
- On systemd-only systems use `journalctl`

**Counting and Extracting:**
- `grep -ic "error" file` counts matching lines (case-insensitive)
- `grep -iE "a|b|c"` matches several patterns
- `awk '{print $1, $2, $3}'` extracts the timestamp
- `sort | uniq -c | sort -rn` ranks the most frequent items

**Alert Scripts:**
- Use variables for log path, pattern and threshold
- Validate the file exists and is readable first
- Compare counts with `-gt` / `-ge`, not `=`
- Use exit codes: `0` OK, `1` warning, `2` critical
- Write alerts to a report file with timestamps

## Safe Practice Steps
1. Check the log exists: `ls -l /var/log/syslog`
2. View the last lines with `sudo tail`
3. Count errors with `grep -ic`
4. Extract timestamps with `awk`
5. Rank top error sources with `sort | uniq -c`
6. Create the fake `~/test_syslog`
7. Write the simple alert script
8. Add threshold and validation
9. Test with `~/test_syslog` before real logs
10. Check the exit code with `echo $?`

## Resources to Use
- `man grep`, `man awk`, `man journalctl`
- `man 5 crontab` for scheduling
- Test scripts on a fake log first

## Struggle Points

**1. Permission denied or missing `/var/log/syslog`**
Many systems restrict log files to root, and modern systemd-only distros may not have a `syslog` file at all. Use `sudo` for reading, and fall back to `journalctl -p err` when the file doesn't exist.

**2. Counting lines vs. counting occurrences, and false matches**
`grep -c` counts matching *lines*, not total occurrences, and `grep "error"` also matches harmless text like "no errors found" or "error_handler". Use `-w`, anchored patterns, or `grep -o | wc -l` when you need exact counts.

**3. Timestamp fields shift with different log formats**
`awk '{print $1, $2, $3}'` works for the classic "Sep 28 10:15:32" format, but single-digit days add extra spaces and newer systems use ISO timestamps (`2026-09-28T10:15:32`), so `$3` is no longer the time. Check one real line with `head -1` first and adjust the field numbers.

## Notes
- Always test alert logic on a fake log before real system logs
- `sudo` is needed for most files in `/var/log`
- Quote variables in scripts: `"$LOGFILE"`
- Use exit codes so other tools (cron, monitoring) can react to your script
- Logs can be huge: use `tail` or `grep` rather than `cat`
- Don't email or send alerts from scripts until the detection logic is tested
