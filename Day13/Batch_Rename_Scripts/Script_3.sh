## Number Files Sequentially

#!/bin/bash
# Rename files to file_001.txt, file_002.txt, ...

count=1
for file in *.txt; do
    [ -e "$file" ] || continue
    newname=$(printf "file_%03d.txt" "$count")
    mv -i -- "$file" "$newname"
    echo "Renamed: $file -> $newname"
    ((count++))
done

## output ->

# Renamed: Script_1.sh -> file_001.sh
# Renamed: Script_2.sh -> file_002.sh
# Renamed: Script_3.sh -> file_003.sh
