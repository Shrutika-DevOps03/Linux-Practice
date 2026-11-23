## Practice Version (Safe Test Log)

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
