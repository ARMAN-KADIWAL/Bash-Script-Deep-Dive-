#!/bin/bash
# Test basic redirection
echo "Testing stdout redirection"
echo "Test message" > test_stdout.txt
cat test_stdout.txt

# Test stderr redirection
echo "Testing stderr redirection"
echo "Error message" 2> test_stderr.txt >&2
cat test_stderr.txt

# Test pipe functionality
echo "Testing pipes"
seq 1 10 | grep -E '[02468]$' | wc -l

# Test here-string
echo "Testing here-string"
wc -w <<< "one two three four five"

# Clean up test files
rm -f test_stdout.txt test_stderr.txt
