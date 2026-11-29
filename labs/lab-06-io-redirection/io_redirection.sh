#!/bin/bash
# Lab 6 - Input & Output Redirection Mastery
# This script demonstrates various I/O redirection techniques

echo "=== Lab 6: I/O Redirection Demonstration ==="
echo "Starting I/O redirection examples..."
echo

# Task 2: Generate sample output to stdout and stderr
echo "=== Task 2: Generating Sample Output ==="

# Send information message to stdout (file descriptor 1)
echo "info: This is an informational message sent to stdout"

# Send warning message to stderr (file descriptor 2)
echo "warn: This is a warning message sent to stderr" >&2

# Send error message to stderr using alternative syntax
echo "error: This is an error message sent to stderr" 1>&2

echo "Sample output generation completed."
echo

# Task 3: Redirect stdout and stderr to separate files
echo "=== Task 3: File Redirection ==="

# Clean up any existing files
rm -f out.txt err.txt combined.txt

# Redirect stdout to out.txt and stderr to err.txt
echo "info: This goes to stdout file" > out.txt
echo "warn: This goes to stderr file" 2> err.txt >&2

# Append more content
echo "info: Additional stdout content" >> out.txt
echo "error: Additional stderr content" 2>> err.txt >&2

# Demonstrate simultaneous redirection
{
    echo "info: Simultaneous redirection test"
    echo "error: This should go to err.txt" >&2
} >> out.txt 2>> err.txt

echo "File redirection completed."

# Verify file sizes using wc -c (character count)
echo "=== File Size Verification ==="
echo "Size of out.txt: $(wc -c < out.txt) bytes"
echo "Size of err.txt: $(wc -c < err.txt) bytes"

# Display file contents for verification
echo "Contents of out.txt:"
cat out.txt
echo
echo "Contents of err.txt:"
cat err.txt
echo

# Task 4: Using pipes to transform text
echo "=== Task 4: Pipe Transformations ==="

# Generate sequence and transform with pipes
echo "Generating numbers 1-100 and applying transformations:"

# Basic pipe: generate numbers and count them
echo "Total numbers generated: $(seq 1 100 | wc -l)"

# Multiple pipes: generate, filter, and sort
echo "Even numbers from 1-20:"
seq 1 20 | grep -E '[02468]$' | sort -n

# Complex pipe chain: generate, filter, transform, and count
echo "Sum of squares of numbers 1-10:"
seq 1 10 | awk '{sum += $1 * $1} END {print sum}'

# Text processing with pipes
echo "Processing sample text with pipes:"
echo "apple banana cherry date elderberry" | tr ' ' '\n' | sort | nl

# Advanced pipe examples
echo "=== Advanced Pipe Examples ==="

# Create sample data file
cat > sample_data.txt << EOF
John,25,Engineer
Jane,30,Doctor
Bob,22,Student
Alice,28,Teacher
Charlie,35,Manager
EOF

echo "Processing CSV data with pipes:"
cat sample_data.txt | cut -d',' -f2 | sort -n | tail -1 | xargs echo "Oldest person's age:"

# Pipe with tee to save intermediate results
echo "Using tee to save intermediate results:"
seq 1 10 | tee numbers.txt | awk '{sum += $1} END {print "Sum:", sum}'

# Task 5: Using tee command
echo "=== Task 5: tee Command Demonstration ==="

# Basic tee usage - output to both stdout and file
echo "Using tee to write to file and display on screen:"
echo "This message goes to both screen and file" | tee tee_output.txt

# tee with append mode
echo "This message is appended" | tee -a tee_output.txt

# tee with multiple files
echo "Writing to multiple files with tee:"
echo "Multiple file output" | tee file1.txt file2.txt file3.txt

# tee in a pipe chain
echo "tee in pipe chain:"
seq 1 5 | tee original_numbers.txt | awk '{print $1 * 2}' | tee doubled_numbers.txt

echo "Contents of files created by tee:"
echo "tee_output.txt:"
cat tee_output.txt
echo
echo "doubled_numbers.txt:"
cat doubled_numbers.txt
echo

# Task 6: Here-strings and Here-documents
echo "=== Task 6: Here-strings and Here-documents ==="

# Here-document example
echo "Creating a multi-line file using here-document:"
cat > heredoc_example.txt << 'EOF'
This is a here-document example.
It allows multiple lines of text
to be written to a file or command
without using multiple echo statements.

Variables are not expanded in single-quoted delimiter.
Current date would be: $(date)
EOF

echo "Contents of heredoc_example.txt:"
cat heredoc_example.txt
echo

# Here-document with variable expansion
echo "Here-document with variable expansion:"
current_user=$(whoami)
current_date=$(date)

cat > heredoc_with_vars.txt << EOF
User: $current_user
Date: $current_date
Working Directory: $(pwd)
EOF

echo "Contents of heredoc_with_vars.txt:"
cat heredoc_with_vars.txt
echo

# Here-string examples
echo "=== Here-string Examples ==="

# Basic here-string
echo "Using here-string to pass data to command:"
wc -w <<< "This is a sample string for word counting"

# Here-string with variable
sample_text="apple banana cherry date elderberry"
echo "Counting words in variable using here-string:"
wc -w <<< "$sample_text"

# Here-string with command substitution
echo "Processing command output with here-string:"
grep "bash" <<< "$(printf 'demo:x:1000:1000:Demo:/home/demo:/bin/bash\nservice:x:1001:1001:Service:/nonexistent:/usr/sbin/nologin')"

# Task 7: Advanced File Descriptor Operations
echo "=== Task 7: File Descriptor Operations ==="

# Open file descriptor for reading
printf 'demo:x:1000:1000:Demo:/home/demo:/bin/bash\n' > demo_accounts.txt
exec 3< demo_accounts.txt
echo "Reading from file descriptor 3 (first line of synthetic account data):"
read -u 3 first_line
echo "$first_line"
exec 3<&-  # Close file descriptor 3

# Open file descriptor for writing
exec 4> fd_output.txt
echo "Writing to file descriptor 4"
echo "This line written via file descriptor 4" >&4
echo "Another line via FD 4" >&4
exec 4>&-  # Close file descriptor 4

echo "Contents written via file descriptor 4:"
cat fd_output.txt
echo

# Swap stdout and stderr
echo "=== Swapping stdout and stderr ==="
exec 5>&1 6>&2  # Save original stdout and stderr
exec 1>&2 2>&5  # Swap them

echo "This should appear as error (was stdout)"
echo "This should appear as normal (was stderr)" >&2

exec 1>&5 2>&6  # Restore original
exec 5>&- 6>&-  # Close temporary descriptors

echo "stdout and stderr restored to normal"

# Task 8: Comprehensive Redirection Examples
echo "=== Task 8: Complex Redirection Scenarios ==="

# Redirect both stdout and stderr to same file
echo "Redirecting both stdout and stderr to same file:"
{
    echo "This is stdout"
    echo "This is stderr" >&2
} > combined_output.txt 2>&1

echo "Contents of combined output:"
cat combined_output.txt
echo

# Redirect stderr to stdout and pipe to another command
echo "Processing both stdout and stderr through pipe:"
{
    echo "Processing data..."
    echo "Warning: Low disk space" >&2
    echo "Data processing complete"
} 2>&1 | grep -E "(Warning|complete)"

# Silent execution (redirect to /dev/null)
echo "Silent execution example:"
echo "This will be silent" > /dev/null 2>&1
echo "Silent execution completed (you shouldn't see the previous message)"

# Log both success and error messages
echo "Logging example:"
{
    echo "$(date): Process started"
    echo "$(date): Warning - deprecated function used" >&2
    echo "$(date): Process completed successfully"
} > process.log 2> error.log

echo "Process log:"
cat process.log
echo "Error log:"
cat error.log
echo

# Final comprehensive demonstration
echo "=== Final Comprehensive Demonstration ==="

# Create a function that demonstrates all concepts
demonstrate_io_redirection() {
    local input_file="demo_input.txt"
    local output_file="demo_output.txt"
    local error_file="demo_error.txt"
    
    # Create input file using here-document
    cat > "$input_file" << 'EOF'
line1
line2
line3
error_line
line5
EOF
    
    # Process file with complex redirection
    {
        echo "Starting file processing..."
        while IFS= read -r line; do
            if [[ "$line" == *"error"* ]]; then
                echo "ERROR: Found error in line: $line" >&2
            else
                echo "PROCESSED: $line"
            fi
        done < "$input_file"
        echo "File processing completed."
    } > "$output_file" 2> "$error_file"
    
    # Display results using tee
    echo "Processing results:" | tee -a "$output_file"
    : > processing_summary.txt
    echo "Output file contents:" | tee -a processing_summary.txt
    cat "$output_file" | tee -a processing_summary.txt
    echo "Error file contents:" | tee -a processing_summary.txt
    cat "$error_file" | tee -a processing_summary.txt
}

# Run the demonstration
demonstrate_io_redirection

echo "=== Lab 6 Completed Successfully ==="
echo "All I/O redirection techniques have been demonstrated."
