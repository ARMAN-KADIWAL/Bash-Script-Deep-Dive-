#!/bin/bash
# File processing with loops

echo "=== File Processing Script ==="

# Create sample files for processing
for i in {1..5}
do
    echo "Sample content for file $i" > "test_file_$i.txt"
    echo "Additional line in file $i" >> "test_file_$i.txt"
done

echo "Created 5 test files"

# Process all text files
echo ""
echo "Processing all .txt files:"
for file in *.txt
do
    if [ -f "$file" ]; then
        echo "--- Processing $file ---"
        line_count=0
        while IFS= read -r line || [ -n "$line" ]
        do
            ((line_count++))
            echo "  Line $line_count: $line"
        done < "$file"
        echo "  Total lines in $file: $line_count"
    fi
done

echo ""
echo "File processing completed!"
