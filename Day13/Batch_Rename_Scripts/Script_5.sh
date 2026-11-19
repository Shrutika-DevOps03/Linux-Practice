## Complete Batch Renamer (Dry Run + Confirmation)

#!/bin/bash
# Usage: ./batch_rename.sh <old_ext> <new_ext>
# Example: ./batch_rename.sh txt md

old_ext="$1"
new_ext="$2"

# Validate arguments
if [ -z "$old_ext" ] || [ -z "$new_ext" ]; then
    echo "Usage: $0 <old_ext> <new_ext>"
    exit 1
fi

# Preview (dry run)
echo "=== PREVIEW ==="
count=0
for file in *."$old_ext"; do
    [ -e "$file" ] || continue
    echo "$file -> ${file%.$old_ext}.$new_ext"
    ((count++))
done

if [ $count -eq 0 ]; then
    echo "No .$old_ext files found."
    exit 0
fi

# Confirm
read -p "Rename $count file(s)? (yes/no): " answer
if [ "$answer" != "yes" ]; then
    echo "Canceled."
    exit 1
fi

# Rename for real
for file in *."$old_ext"; do
    [ -e "$file" ] || continue
    mv -i -- "$file" "${file%.$old_ext}.$new_ext"
done
echo "Done! Renamed $count file(s)."


## Output ->
Usage: ./Script_5.sh <old_ext> <new_ext>
