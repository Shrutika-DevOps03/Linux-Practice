## Until Loops (runs until condition is TRUE)

#!/bin/bash
count=1
until [ $count -gt 5 ]; do
    echo "Count: $count"
    ((count++))
done


## Output ->
# Count: 1
# Count: 2
# Count: 3
# Count: 4
# Count: 5
