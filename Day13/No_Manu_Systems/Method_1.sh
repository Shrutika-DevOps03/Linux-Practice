## Method 1: select (builds a numbered manu automatically)

#!/bin/bash
PS3="Choose an option: "          # Prompt shown below the menu

select choice in "List files" "Show date" "Show disk usage" "Quit"; do
    case $choice in
        "List files")      ls -l ;;
        "Show date")       date ;;
        "Show disk usage") df -h ;;
        "Quit")            echo "Goodbye!"; break ;;
        *)                 echo "Invalid option: $REPLY" ;;
    esac
done

## Output ->

# 1) List files
# 2) Show date
# 3) Show disk usage
# 4) Quit

# Choose an option: 1
# total 4
# -rwxr-xr-x 1 shrutika_s_patankar shrutika_s_patankar 463 Nov 16 16:25 Method_1.sh
# -rwxr-xr-x 1 shrutika_s_patankar shrutika_s_patankar   0 Nov 16 16:22 Method_2.sh

# Choose an option: 2
# Mon Nov 16 16:28:11 UTC 2026

# Choose an option: 3
# Filesystem      Size  Used Avail Use% Mounted on
# none            1.9G     0  1.9G   0% /usr/lib/modules/6.18.33.2-microsoft-standard-WSL2
# none            1.9G  4.0K  1.9G   1% /mnt/wsl
# drivers         475G  190G  286G  40% /usr/lib/wsl/drivers
# /dev/sdd       1007G   15G  942G   2% /
# none            1.9G   40K  1.9G   1% /mnt/wslg
# none            1.9G     0  1.9G   0% /usr/lib/wsl/lib
# rootfs          1.9G  2.8M  1.9G   1% /init
# none            1.9G  524K  1.9G   1% /run
# none            1.9G     0  1.9G   0% /run/lock
# none            1.9G     0  1.9G   0% /run/shm
# none            1.9G   80K  1.9G   1% /mnt/wslg/versions.txt
# none            1.9G   80K  1.9G   1% /mnt/wslg/doc
# C:\             475G  190G  286G  40% /mnt/c
# tmpfs           1.9G     0  1.9G   0% /tmp
# none            1.0M     0  1.0M   0% /run/credentials/systemd-journald.service
# none            1.0M     0  1.0M   0% /run/credentials/systemd-resolved.service
# tmpfs           382M   12K  382M   1% /run/user/1000
# none            1.0M     0  1.0M   0% /run/credentials/getty@tty1.service

# Choose an option: 4
# Goodbye!
