#!/bin/bash

# check arguments
if [ "$#" -ne 3 ]; then
    echo "Usage: $0 <source_dir> <target_dir> <prefix>"
    exit 1
fi

source_dir="$1"
target_dir="$2"
prefix="$3"

# create target directory if needed
mkdir -p "$target_dir"

# build timestamp
timestamp=$(date +"%Y_%m_%d_%H_%M")

# build archive name
archive_name="${prefix}${USER}_${timestamp}.tar.gz"

# create tar.gz archive
tar -czf "${target_dir}/${archive_name}" -C "$source_dir" .

echo "Archive created: ${target_dir}/${archive_name}"
