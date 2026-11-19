## Basic Loops

#!/bin/bash

for i in {1..5}; do 
    echo "Number $i"; done

count=1
while [ $count -le 3 ]; do 
    echo "Loop $count"; ((count++)); done


## Output ->

# Number 1
# Number 2
# Number 3
# Number 4
# Number 5
# Loop 1
# Loop 2
# Loop 3
