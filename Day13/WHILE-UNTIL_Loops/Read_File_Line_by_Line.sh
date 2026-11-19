## Read a File Line by Line

#!/bin/bash
while IFS= read -r line; do
    echo "Line: $line"
done < While_Loop.sh



## Output ->

# Line: ## While Loop (runs While condition is true)
# Line:
# Line: #!/bin/bash
# Line: count=1
# Line: while [ $count -le 5 ]; do
# Line:     echo "Count: $count"
# Line:     ((count++))
# Line: done
# Line:
# Line:
# Line: # Output ->
# Line: # Count: 1
# Line: # Count: 2
# Line: # Count: 3
# Line: # Count: 4
# Line: # Count: 5
