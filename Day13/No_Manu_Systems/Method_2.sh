## Method 2: Manual Menu with while + case

#!/bin/bash

while true; do
    echo ""
    echo "========== MAIN MENU =========="
    echo "1. List files"
    echo "2. Show current date"
    echo "3. Show disk usage"
    echo "4. Show logged-in users"
    echo "5. Quit"
    echo "==============================="
    read -p "Enter choice [1-5]: " choice

    case $choice in
        1) ls -l ;;
        2) date ;;
        3) df -h ;;
        4) who ;;
        5) echo "Goodbye!"; exit 0 ;;
        *) echo "Invalid choice. Please enter 1-5." ;;
    esac
done


## Output ->

"""
========== MAIN MENU ==========
1. List files
2. Show current date
3. Show disk usage
4. Show logged-in users
5. Quit
===============================
Enter choice [1-5]: 1
total 8
-rwxr-xr-x 1 shrutika_s_patankar shrutika_s_patankar 1946 Nov 16 16:30 Method_1.sh
-rwxr-xr-x 1 shrutika_s_patankar shrutika_s_patankar  558 Nov 16 16:33 Method_2.sh

========== MAIN MENU ==========
1. List files
2. Show current date
3. Show disk usage
4. Show logged-in users
5. Quit
===============================
Enter choice [1-5]: 2
Mon Nov 16 16:33:23 UTC 2026

========== MAIN MENU ==========
1. List files
2. Show current date
3. Show disk usage
4. Show logged-in users
5. Quit
===============================
Enter choice [1-5]: 3
Filesystem      Size  Used Avail Use% Mounted on
none            1.9G     0  1.9G   0% /usr/lib/modules/6.18.33.2-microsoft-standard-WSL2
none            1.9G  4.0K  1.9G   1% /mnt/wsl
drivers         475G  190G  286G  40% /usr/lib/wsl/drivers
/dev/sdd       1007G   15G  942G   2% /
none            1.9G   40K  1.9G   1% /mnt/wslg
none            1.9G     0  1.9G   0% /usr/lib/wsl/lib
rootfs          1.9G  2.8M  1.9G   1% /init
none            1.9G  524K  1.9G   1% /run
none            1.9G     0  1.9G   0% /run/lock
none            1.9G     0  1.9G   0% /run/shm
none            1.9G   80K  1.9G   1% /mnt/wslg/versions.txt
none            1.9G   80K  1.9G   1% /mnt/wslg/doc
C:\             475G  190G  286G  40% /mnt/c
tmpfs           1.9G     0  1.9G   0% /tmp
none            1.0M     0  1.0M   0% /run/credentials/systemd-journald.service
none            1.0M     0  1.0M   0% /run/credentials/systemd-resolved.service
tmpfs           382M   12K  382M   1% /run/user/1000
none            1.0M     0  1.0M   0% /run/credentials/getty@tty1.service

========== MAIN MENU ==========
1. List files
2. Show current date
3. Show disk usage
4. Show logged-in users
5. Quit
===============================
Enter choice [1-5]: 4

========== MAIN MENU ==========
1. List files
2. Show current date
3. Show disk usage
4. Show logged-in users
5. Quit
===============================
Enter choice [1-5]: 5
Goodbye!

"""

