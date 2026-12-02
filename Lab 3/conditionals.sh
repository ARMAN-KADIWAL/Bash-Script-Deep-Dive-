#!/bin/bash

# Clear the screen for better presentation
if [[ -t 1 && -n ${TERM:-} ]]; then clear; fi

echo "==================================="
echo "    Number Classification Tool    "
echo "==================================="
echo

# Prompt user to enter a number
echo "Please enter a number:"
IFS= read -r -p "Number: " user_number || exit 1
echo

# Check if input is a valid number
if ! [[ "$user_number" =~ ^-?[0-9]+$ ]]; then
    echo "Error: Please enter a valid integer number."
    exit 1
fi

# Normalize decimal input before Bash arithmetic (no octal interpretation).
digits=${user_number#-}
if (( ${#digits} > 18 )); then
    echo "Error: Please enter at most 18 digits."
    exit 1
fi
value=$((10#$digits))
if [[ $user_number == -* ]]; then value=$((-value)); fi

# Check if number is positive, negative, or zero
echo "Analyzing your number: $user_number"
echo "-----------------------------------"

if [ "$value" -gt 0 ]; then
    echo "Result: $user_number is a POSITIVE number"
    number_type="positive"
elif [ "$value" -lt 0 ]; then
    echo "Result: $user_number is a NEGATIVE number"
    number_type="negative"
else
    echo "Result: $user_number is ZERO"
    number_type="zero"
fi

# Additional classification: Even or Odd (only for non-zero numbers)
if [ "$value" -ne 0 ]; then
    echo
    echo "Additional Analysis:"
    echo "-------------------"
    
    if [ $((value % 2)) -eq 0 ]; then
        echo "Classification: $user_number is an EVEN number"
        parity="even"
    else
        echo "Classification: $user_number is an ODD number"
        parity="odd"
    fi
else
    echo "Note: Zero is even"
    parity="even"
fi

echo
echo "==================================="
echo "           SUMMARY REPORT          "
echo "==================================="
echo "Number entered: $user_number"
echo "Type: $number_type"
echo "Parity: $parity"
echo "==================================="

echo
echo "Performing additional operations..."

# Create a temporary file to demonstrate exit status
temp_file=$(mktemp "${TMPDIR:-/tmp}/number_analysis.XXXXXX") || exit 1
trap 'rm -f -- "$temp_file"' EXIT
echo "Analysis for number: $user_number" > "$temp_file"

# Check if the file creation was successful
if [ $? -eq 0 ]; then
    echo "Success: Temporary analysis file created successfully"
    echo "File location: $temp_file"
else
    echo "Error: Failed to create temporary file"
    exit 1
fi

# Append analysis results to the file
{
    echo "Number type: $number_type" &&
    echo "Parity: $parity" &&
    echo "Analysis date: $(date)"
} >> "$temp_file"

# Check if append operation was successful
if [ $? -eq 0 ]; then
    echo "Success: Analysis results saved to file"
else
    echo "Warning: Could not save complete analysis"
fi

# Display file contents
echo
echo "File Contents:"
echo "-------------"
cat "$temp_file"

# Check if cat command was successful
if [ $? -eq 0 ]; then
    echo
    echo "Success: File contents displayed successfully"
else
    echo "Error: Could not display file contents"
fi

# Clean up temporary file
echo
echo "Cleaning up temporary files..."
rm "$temp_file"

# Check if cleanup was successful
if [ $? -eq 0 ]; then
    echo "Success: Cleanup completed successfully"
else
    echo "Warning: Could not remove temporary file"
fi

echo
echo "Analysis complete. Thank you for using the Number Classification Tool!"
