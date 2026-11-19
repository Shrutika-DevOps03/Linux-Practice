## Change File Extension

#!/bin/bash
# Change .txt to .md

for file in *.txt; do
    [ -e "$file" ] || continue
    mv -i -- "$file" "${file%.txt}.md"
    echo "Renamed: $file -> ${file%.txt}.md"
done


## Output ->

# Renamed: Script_1.sh -> Script_1.md
# Renamed: Script_2.sh -> Script_2.md
# Renamed: backup_Script_1.sh -> backup_Script_1.md
# Renamed: backup_Script_2.sh -> backup_Script_2.md
# Renamed: backup_Script_3.sh -> backup_Script_3.md
# Renamed: backup_Script_4.sh -> backup_Script_4.md
# Renamed: backup_Srcipt_5.sh -> backup_Srcipt_5.md
