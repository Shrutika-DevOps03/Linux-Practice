## Loop Over a Range

#!/bin/bash
for i in {1..5}; do
    echo "Number: $i"			# 1 2 3 4 5
done

for i in {0..20..5}; do
    echo "$i"				# 0 5 10 15 20 (step of 5)
done

for i in $(seq 1 5); do
    echo "$i"				# Same as {1..5}, works with variables
done
