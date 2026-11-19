## Batch Rename


cd /tmp/loop_practice

# Dry run first (just echo, no mv)
for file in report*.txt; do echo "$file -> ${file%.txt}.md"; done

# Real rename
for file in report*.txt; do mv -i -- "$file" "${file%.txt}.md"; done
ls
