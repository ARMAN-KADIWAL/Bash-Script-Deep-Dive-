#!/bin/bash
# Lab 4 - Implementing Loops in Bash
# Author: ARMAN-KADIWAL
# Description: This script demonstrates for, while, and until loops

echo "=== Bash Loops Demonstration ==="
echo "Lab 4 - Loop Implementation Examples"
echo "=================================="

# Task 1: For Loop - Print numbers 1 to 10
echo ""
echo "--- For Loop Example ---"
echo "Printing numbers 1 to 10:"

for number in {1..10}
do
    echo "Number: $number"
done

echo "For loop completed!"

# Alternative for loop methods
echo ""
echo "--- Alternative For Loop Methods ---"

# Method 1: Using seq command
echo "Using seq command (1 to 5):"
for i in $(seq 1 5)
do
    echo "Seq number: $i"
done

# Method 2: C-style for loop
echo "Using C-style syntax (1 to 3):"
for ((i=1; i<=3; i++))
do
    echo "C-style number: $i"
done

# Method 3: Iterating over a list
echo "Iterating over a word list:"
for word in apple banana cherry
do
    echo "Fruit: $word"
done

# Task 2: While Loop - Read lines from file
echo ""
echo "--- While Loop Example ---"
echo "Reading lines from sample_data.txt:"

# Method 1: Using while loop with file input
if [[ ! -f sample_data.txt ]]; then echo "Error: sample_data.txt not found!" >&2; exit 1; fi
line_number=1
while IFS= read -r line || [ -n "$line" ]
do
    echo "Line $line_number: $line"
    ((line_number++))
done < sample_data.txt

echo "While loop file reading completed!"

# Method 2: Counter-based while loop
echo ""
echo "Counter-based while loop (countdown from 5):"
counter=5
while [ $counter -gt 0 ]
do
    echo "Countdown: $counter"
    ((counter--))
    sleep 1
done
echo "Countdown finished!"

# Task 3: Until Loop - Interactive user input
echo ""
echo "--- Until Loop Example ---"
echo "Interactive loop - type 'exit' to quit"
echo "Enter any text (or 'exit' to stop):"

user_input=""
until [ "$user_input" = "exit" ]
do
    IFS= read -r -p "Your input: " user_input || { echo "End of input"; break; }
    if [ "$user_input" != "exit" ]; then
        echo "You entered: $user_input"
        echo "Length: ${#user_input} characters"
    else
        echo "Exit command received. Stopping loop..."
    fi
done

echo "Until loop completed!"

# Non-interactive until loop example
echo ""
echo "Non-interactive until loop (counting up to 3):"
count=1
until [ $count -gt 3 ]
do
    echo "Count is: $count"
    ((count++))
done
echo "Until loop counting completed!"

# Advanced loop techniques
echo ""
echo "--- Advanced Loop Techniques ---"

# Using break statement
echo "For loop with break (stops at 5):"
for i in {1..10}
do
    if [ $i -eq 5 ]; then
        echo "Breaking at $i"
        break
    fi
    echo "Processing: $i"
done

# Using continue statement
echo ""
echo "For loop with continue (skips even numbers):"
for i in {1..8}
do
    if [ $((i % 2)) -eq 0 ]; then
        echo "Skipping even number: $i"
        continue
    fi
    echo "Processing odd number: $i"
done

# Nested loops example
echo ""
echo "--- Nested Loops Example ---"
echo "Multiplication table (3x3):"

for i in {1..3}
do
    for j in {1..3}
    do
        result=$((i * j))
        echo -n "$i x $j = $result  "
    done
    echo ""  # New line after each row
done

# Error handling in loops
echo ""
echo "--- Loop Error Handling ---"

# Check if file exists before processing
if [ -f "sample_data.txt" ]; then
    echo "Processing existing file with error handling:"
    line_count=0
    while IFS= read -r line || [ -n "$line" ]
    do
        if [ -n "$line" ]; then
            ((line_count++))
            echo "Valid line $line_count: $line"
        else
            echo "Warning: Empty line detected"
        fi
    done < sample_data.txt
    echo "Total lines processed: $line_count"
else
    echo "Error: sample_data.txt not found!"
fi
