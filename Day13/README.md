# Day 13: Master Loops, Menus and Batch Renaming

**Time Spent:** 60 min
**Difficulty:** ⭐⭐⭐ Intermediate

## Today's Learning
- Write `for` loops (list, range, C-style)
- Write `while` loops (and `until`)
- Loop through a list of files safely
- Control loops with `break` and `continue`
- Create a numbered menu system (`select` and `case`)
- Write a script to batch rename files

## FOR Loops

### Loop Over a List
```bash
#!/bin/bash
for fruit in apple banana cherry; do
    echo "Fruit: $fruit"
done
```

### Loop Over a Range
```bash
for i in {1..5}; do               # 1 2 3 4 5
    echo "Number: $i"
done

for i in {0..20..5}; do           # 0 5 10 15 20 (step of 5)
    echo "$i"
done

for i in $(seq 1 5); do           # Same as {1..5}, works with variables
    echo "$i"
done
```

### C-Style For Loop
```bash
for (( i=1; i<=5; i++ )); do
    echo "Count: $i"
done
```

## WHILE and UNTIL Loops

### While Loop (runs while condition is TRUE)
```bash
count=1
while [ $count -le 5 ]; do
    echo "Count: $count"
    ((count++))
done
```

### Until Loop (runs until condition is TRUE)
```bash
count=1
until [ $count -gt 5 ]; do
    echo "Count: $count"
    ((count++))
done
```

### Read a File Line by Line
```bash
while IFS= read -r line; do
    echo "Line: $line"
done < input.txt
```

### Break and Continue
```bash
for i in {1..10}; do
    if [ $i -eq 3 ]; then
        continue                  # Skip 3, go to next iteration
    fi
    if [ $i -eq 6 ]; then
        break                     # Stop the loop entirely
    fi
    echo "$i"                     # Prints 1 2 4 5
done
```

## Loop Through Files

### Basic File Loop
```bash
# Use a glob (wildcard) - NOT $(ls)
for file in *.txt; do
    echo "Processing: $file"
done

# Loop through a directory
for file in /tmp/practice/*; do
    if [ -f "$file" ]; then
        echo "File: $file"
    elif [ -d "$file" ]; then
        echo "Directory: $file"
    fi
done
```

### Handle the "No Match" Case
```bash
for file in *.log; do
    [ -e "$file" ] || { echo "No .log files found"; break; }
    echo "Found: $file"
done
```

### Useful File Loop Examples
```bash
# Show size of each file
for file in *.txt; do
    echo "$file: $(wc -c < "$file") bytes"
done

# Count lines in every .txt file
for file in *.txt; do
    echo "$file: $(wc -l < "$file") lines"
done

# Loop over lines from a command
find . -name "*.txt" | while read -r file; do
    echo "Found: $file"
done
```

## Numbered Menu Systems

### Method 1: `select` (builds a numbered menu automatically)
```bash
#!/bin/bash
PS3="Choose an option: "          # Prompt shown below the menu

select choice in "List files" "Show date" "Show disk usage" "Quit"; do
    case $choice in
        "List files")      ls -l ;;
        "Show date")       date ;;
        "Show disk usage") df -h ;;
        "Quit")            echo "Goodbye!"; break ;;
        *)                 echo "Invalid option: $REPLY" ;;
    esac
done
```

### Method 2: Manual Menu with `while` + `case`
```bash
#!/bin/bash

while true; do
    echo ""
    echo "========== MAIN MENU =========="
    echo "1. List files"
    echo "2. Show current date"
    echo "3. Show disk usage"
    echo "4. Show logged-in users"
    echo "5. Quit"
    echo "==============================="
    read -p "Enter choice [1-5]: " choice

    case $choice in
        1) ls -l ;;
        2) date ;;
        3) df -h ;;
        4) who ;;
        5) echo "Goodbye!"; exit 0 ;;
        *) echo "Invalid choice. Please enter 1-5." ;;
    esac
done
```

## Batch Rename Scripts

### Safe Rule: Preview First, Rename Second
Always print what WOULD happen (dry run) before running `mv`.

### Script 1: Add a Prefix
```bash
#!/bin/bash
# Add prefix "backup_" to all .txt files

for file in *.txt; do
    [ -e "$file" ] || continue
    mv -i -- "$file" "backup_$file"
    echo "Renamed: $file -> backup_$file"
done
```

### Script 2: Change File Extension
```bash
#!/bin/bash
# Change .txt to .md

for file in *.txt; do
    [ -e "$file" ] || continue
    mv -i -- "$file" "${file%.txt}.md"
    echo "Renamed: $file -> ${file%.txt}.md"
done
```

### Script 3: Number Files Sequentially
```bash
#!/bin/bash
# Rename files to file_001.txt, file_002.txt, ...

count=1
for file in *.txt; do
    [ -e "$file" ] || continue
    newname=$(printf "file_%03d.txt" "$count")
    mv -i -- "$file" "$newname"
    echo "Renamed: $file -> $newname"
    ((count++))
done
```

### Script 4: Replace Spaces with Underscores
```bash
#!/bin/bash

for file in *\ *; do
    [ -e "$file" ] || continue
    newname="${file// /_}"
    mv -i -- "$file" "$newname"
    echo "Renamed: $file -> $newname"
done
```

### Script 5: Complete Batch Renamer (Dry Run + Confirmation)
```bash
#!/bin/bash
# Usage: ./batch_rename.sh <old_ext> <new_ext>
# Example: ./batch_rename.sh txt md

old_ext="$1"
new_ext="$2"

# Validate arguments
if [ -z "$old_ext" ] || [ -z "$new_ext" ]; then
    echo "Usage: $0 <old_ext> <new_ext>"
    exit 1
fi

# Preview (dry run)
echo "=== PREVIEW ==="
count=0
for file in *."$old_ext"; do
    [ -e "$file" ] || continue
    echo "$file -> ${file%.$old_ext}.$new_ext"
    ((count++))
done

if [ $count -eq 0 ]; then
    echo "No .$old_ext files found."
    exit 0
fi

# Confirm
read -p "Rename $count file(s)? (yes/no): " answer
if [ "$answer" != "yes" ]; then
    echo "Canceled."
    exit 1
fi

# Rename for real
for file in *."$old_ext"; do
    [ -e "$file" ] || continue
    mv -i -- "$file" "${file%.$old_ext}.$new_ext"
done
echo "Done! Renamed $count file(s)."
```

## Practice Commands

### Create a Safe Test Directory
```bash
mkdir -p /tmp/loop_practice && cd /tmp/loop_practice

touch report1.txt report2.txt report3.txt
touch "my notes.txt" "old data.txt"
echo "hello" > hello.txt

ls -l
```

### Practice 1: Basic Loops
```bash
for i in {1..5}; do echo "Number $i"; done

count=1
while [ $count -le 3 ]; do echo "Loop $count"; ((count++)); done
```

### Practice 2: Loop Through Files
```bash
for file in /tmp/loop_practice/*.txt; do
    echo "$file has $(wc -c < "$file") bytes"
done
```

### Practice 3: Build the Menu
```bash
cat > /tmp/loop_practice/menu.sh << 'EOF'
#!/bin/bash
while true; do
    echo "1) List files  2) Date  3) Quit"
    read -p "Choice: " c
    case $c in
        1) ls ;;
        2) date ;;
        3) exit 0 ;;
        *) echo "Invalid" ;;
    esac
done
EOF
chmod +x /tmp/loop_practice/menu.sh
/tmp/loop_practice/menu.sh
```

### Practice 4: Batch Rename
```bash
cd /tmp/loop_practice

# Dry run first (just echo, no mv)
for file in report*.txt; do echo "$file -> ${file%.txt}.md"; done

# Real rename
for file in report*.txt; do mv -i -- "$file" "${file%.txt}.md"; done
ls
```

## Key Takeaways

**Loops:**
- `for x in list; do ... done` - iterate over items
- `for x in {1..5}` - number ranges
- `while [ cond ]; do ... done` - repeat while true
- `until [ cond ]; do ... done` - repeat until true
- `break` exits the loop, `continue` skips to next iteration

**File Loops:**
- Use globs: `for f in *.txt` (NOT `for f in $(ls)`)
- Always quote: `"$file"` (handles spaces in names)
- Check `[ -e "$file" ]` in case no files match

**Menus:**
- `select` = quick automatic numbered menu
- `while true` + `read` + `case` = full control
- Always include a default `*)` for invalid input and a Quit option

**Batch Rename:**
- `${file%.txt}` removes extension from the end
- `${file// /_}` replaces all spaces with underscores
- `mv -i --` asks before overwriting and handles dash-names
- Always do a dry run (echo) before the real `mv`

## Safe Practice Steps
1. Create `/tmp/loop_practice` with test files
2. Write a `for` loop over a list
3. Write a `for` loop over a number range
4. Write a `while` loop with a counter
5. Loop through `*.txt` files and print sizes
6. Use `break` and `continue` in a loop
7. Build a `select` menu
8. Build a `while` + `case` menu
9. Do a dry-run rename with `echo`
10. Run the real batch rename with `mv -i`

## Resources to Use
- Bash manual: `man bash` (search "Compound Commands")
- `help for`, `help while`, `help select`, `help case`
- Practice in `/tmp` only; never first-run rename scripts on real files

## Common Mistakes

```bash
# WRONG: Parsing ls output (breaks on spaces)
for file in $(ls); do echo $file; done

# CORRECT: Use a glob
for file in *; do echo "$file"; done

# WRONG: Unquoted variable in mv
mv $file new_$file                # Breaks on "my notes.txt"

# CORRECT
mv -- "$file" "new_$file"

# WRONG: Infinite while loop (forgot to change the counter)
count=1
while [ $count -le 5 ]; do echo "$count"; done

# CORRECT: Update the counter
while [ $count -le 5 ]; do echo "$count"; ((count++)); done

# WRONG: Missing 'do' or 'done'
for i in 1 2 3
    echo "$i"
done

# CORRECT
for i in 1 2 3; do
    echo "$i"
done
```

## Notes
- If a script gets stuck in an infinite loop, press `Ctrl+C`
- Dry-run every rename or delete script first
- `for f in *.txt` handles spaces; `for f in $(ls)` does not
- `((count++))` is the cleanest way to increment a counter
- `while read` is the right tool for line-by-line file processing
- `select` is quick for prototypes; `while` + `case` gives more control
- Keep loops small and test with 2-3 files before running on many
