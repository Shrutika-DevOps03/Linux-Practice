## Number Files Sequentially

#!/bin/bash
# Rename files to file_001.txt, file_002.txt, ...

count=1
for file in *.sh; do
    [ -e "$file" ] || continue
    newname=$(printf "file_%03d.sh" "$count")
    mv -i -- "$file" "$newname"
    echo "Renamed: $file -> $newname"
    ((count++))
done


# Output ->


