# Edit your schedule: crontab -e
# Run every 10 minutes and save output:
*/10 * * * * /home/shrutika_s_patankar/log_alert.sh /var/log/syslog 5 >> /home/shrutika_s_patankar/alert_output.log 2>&1
