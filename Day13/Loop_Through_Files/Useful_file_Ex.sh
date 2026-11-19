### Useful File Loop Example

## Show Size of each file

#!/bin/bash
for file in *.sh; do
    echo "$file: $(wc -c < "$file") bytes"
done

## Output ->

# Basic_File_Loop.sh: 446 bytes
# No_Match_case.sh: 400 bytes
# Useful_file_Ex.sh: 136 bytes


## Count lines in every .sh file

for file in *.sh; do
    echo "$file: $(wc -l < "$file") lines"
done

## Output ->

# Basic_File_Loop.sh: 26 lines
# No_Match_case.sh: 24 lines
# Useful_file_Ex.sh: 22 lines


## Loop over lines from a command

find . -name "*.sh" | while read -r file; do
    echo "Found: $file"
done

## Output ->

# Found: ./Basic_File_Loop.sh
# Found: ./No_Match_case.sh
# Found: ./Useful_file_Ex.sh
