## Build the menu


cat > /Day13/Practice_Commands/Manu.sh << 'EOF'
#!/bin/bash
while true; do
    echo "1) List files   2) Date    3) Quit"
    read -p "Choice: " c
    case $c in
        1) ls ;;
  	2) date ;;
	3) exit 0 ;;
	*) echo "Invalid" ;;
    esac
done
EOF
chmod +x /Day13/Practice_Commands/Manu.sh
/Day13/Practice_Commands/Manu.sh
