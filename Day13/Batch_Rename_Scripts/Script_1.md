## Add a prefix 

#!/bin/bash
# Add prefix "backup_" to all .txt files

for file in *.txt; do
    [ -e "$file" ] || continue
    mv -i -- "$file" "backup_$file"
    echo "Renamed: $file -> backup_$file"
done


## Output ->

# Renamed: Script_1.sh -> backup_Script_1.sh
# Renamed: Script_2.sh -> backup_Script_2.sh
# Renamed: Script_3.sh -> backup_Script_3.sh
# Renamed: Script_4.sh -> backup_Script_4.sh
# Renamed: Srcipt_5.sh -> backup_Srcipt_5.sh
