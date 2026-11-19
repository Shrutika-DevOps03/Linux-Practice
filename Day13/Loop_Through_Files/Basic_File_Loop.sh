## Basic File Loop

# Use a glob (wildcard) - NOT $(ls)

#!/bin/bash
for file in *.sh; do
    echo "Processing: $file"
done

## Output ->
# Processing: Basic_File_Loop.sh
# Processing: No_Match_case.sh
# Processing: Useful_file_Ex.sh



# Loop through a directory

#!/bin/bash
for file in /Linux-Practice/Day13/*; do
    if [ -f "$file" ]; then
        echo "File: $file"
    elif [ -d "$file" ]; then
        echo "Directory: $file"
    fi
done
