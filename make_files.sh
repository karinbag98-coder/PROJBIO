#!/bin/bash

# check number of arguments
if [ "$#" -ne 3 ]; then
    echo "Usage: $0 <target_dir> <num_files> <prefix>"
    exit 1
fi

target_dir="$1"
num_files="$2"
prefix="$3"

# create target directory if it does not exist
mkdir -p "$target_dir"

# create N files
for (( i=1; i<=num_files; i++ )); do
    file_path="${target_dir}/${prefix}${i}.txt"
    {
        echo "file path: $file_path"
        echo "user: $USER"
    } > "$file_path"
done

# list files in target directory
ls -1 "$target_dir"
