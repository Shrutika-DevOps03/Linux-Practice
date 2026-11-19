## Handle the "No Match" Case

#!bin/bash
for file in *.sh; do
    [ -e "$file" ] || { echo "No .sh files found"; break; }
    echo "Found: $file"
done


## Output ->

# Found: Basic_File_Loop.sh
# Found: No_Match_case.sh
# Found: Useful_file_Ex.sh


for file in *.log; do
    [ -e "$file" ] || { echo "No .log files found"; break; }
    echo "Found: $file"
done

## Output ->

# No .log files found
