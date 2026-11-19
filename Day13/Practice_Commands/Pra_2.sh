## Loop through files

#!/bin/bash
for file in /Day13/Practice_Commands/*.sh; do
    echo "$file has $(wc -c < "$file") bytes"
done
