#!/bin/bash

# check arguments
if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <archive_file> <extract_dir>"
    exit 1
fi

archive_file="$1"
extract_dir="$2"

# create directory if needed
mkdir -p "$extract_dir"

# extract archive
tar -xzf "$archive_file" -C "$extract_dir"

echo "Files extracted to: $extract_dir"
echo

# list all files recursively
echo "Extracted files:"
find "$extract_dir" -type f
echo

# print file contents
echo "File contents:"
for file in $(find "$extract_dir" -type f); do
    echo "----- $file -----"
    cat "$file"
    echo
done
