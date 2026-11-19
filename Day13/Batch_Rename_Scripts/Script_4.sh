## Replace Spaces with Underscores

#!/bin/bash

for file in *\ *; do
    [ -e "$file" ] || continue
    newname="${file// /_}"
    mv -i -- "$file" "$newname"
    echo "Renamed: $file -> $newname"
done
