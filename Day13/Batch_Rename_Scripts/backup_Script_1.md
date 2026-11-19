## Add a Prefix

#!/bin/bash
# Add prefix "backup_" to all .sh files

for file in *.sh; do
    [ -e "$file" ] || continue
    mv -i -- "$file" "backup_$file"
    echo "Renamed: $file -> backup_$file"
done
