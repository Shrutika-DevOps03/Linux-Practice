# 1. Does the log exist? Can you read it?
ls -l /var/log/syslog

# Output ->
-rw-r----- 1 syslog adm 4461736 Nov 23 06:49 /var/log/syslog

# 2. Look at it
sudo tail -n 5 /var/log/syslog

# Output ->
2026-11-23T06:45:18.245973+00:00 SHRUTIKA systemd[1]: wsl-pro.service: Deactivated successfully.
2026-11-23T06:45:18.249825+00:00 SHRUTIKA systemd[1]: wsl-pro.service: Consumed 1.513s CPU time over 11min 7.323s wall clock time, 59.2M memory peak.
2026-11-23T06:49:11.139635+00:00 SHRUTIKA systemd[1]: Starting systemd-tmpfiles-clean.service - Cleanup of Temporary Directories...
2026-11-23T06:49:11.418950+00:00 SHRUTIKA systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.
2026-11-23T06:49:11.419808+00:00 SHRUTIKA systemd[1]: Finished systemd-tmpfiles-clean.service - Cleanup of Temporary Directories.

# 3. Count errors
sudo grep -ic "error" /var/log/syslog

# Output ->
495

# 4. Extract timestamps
sudo grep -i "error" /var/log/syslog | awk '{print $1, $2, $3}' | head -5

# Output ->
2026-08-09T16:21:49.085363+00:00 SHRUTIKA systemd[1]:
2026-08-09T16:21:49.085367+00:00 SHRUTIKA systemd[1]:
2026-08-09T16:21:49.085603+00:00 SHRUTIKA snapd[197]:
2026-08-09T16:21:49.086545+00:00 SHRUTIKA kernel:
2026-08-09T16:21:49.086606+00:00 SHRUTIKA kernel:

# 5. Top error sources
sudo grep -i "error" /var/log/syslog | awk '{print $5}' | sort | uniq -c | sort -rn | head -5

# Output ->
grep: /var/log/syslog: binary file matches
     62 -
     28 Correctable
     23 (108)
     22 level=info
     15 level=error

# 6. Run the alert script on your test log
~/log_alert.sh ~/test_syslog 2
echo "Exit code: $?"

# Output ->

