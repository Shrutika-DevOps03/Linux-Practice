## Change File Extension

#!/bin/bash
# Change .sh to .md

for file in *.sh; do
    [ -e "$file" ] || continue
    mv -i -- "$file" "${file%.sh}.md"
    echo "Renamed: $file -> ${file%.sh}.md"
done
