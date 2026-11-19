## While Loop (runs While condition is true)

#!/bin/bash
count=1
while [ $count -le 5 ]; do
    echo "Count: $count"
    ((count++))
done


# Output ->
# Count: 1
# Count: 2
# Count: 3
# Count: 4
# Count: 5
