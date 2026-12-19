#!/bin/bash

echo "===== SIMPLE CALCULATOR ====="
echo "1. Addition"
echo "2. Subtraction"
echo "3. Multiplication"
echo "4. Division"

read -r -p "Enter your choice: " choice
read -r -p "Enter first number: " a
read -r -p "Enter second number: " b

if ! [[ "$a" =~ ^-?(0|[1-9][0-9]*)$ && "$b" =~ ^-?(0|[1-9][0-9]*)$ ]]; then
    echo "Error: Please enter valid integers"
    exit 1
fi

case "$choice" in

    1)
        echo "Result: $((a + b))"
        ;;

    2)
        echo "Result: $((a - b))"
        ;;

    3)
        echo "Result: $((a * b))"
        ;;

    4)
        if (( b == 0 )); then
            echo "Error: Cannot divide by zero"
        else
            echo "Result: $((a / b))"
        fi
        ;;

    *)
        echo "Error: Invalid choice"
        ;;

esac
