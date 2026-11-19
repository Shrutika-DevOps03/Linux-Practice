## Break and Continue

#!/bin/bash
for i in {1..10}; do
    if [ $i -eq 3 ]; then
	continue                      # skip 3, go to next iteration
    fi
    if [ $i -eq 6 ]; then
	break                         # Stop the loop entirely
    fi
    echo "$i"                         # Prints 1 2 4 5
done


## Output ->

# 1
# 2
# 4
# 5
