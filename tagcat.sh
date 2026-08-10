#!/bin/sh

if [ $# -lt 2 ]; then
    echo "Usage: $0 HEADER file1 [file2 ...]"
    exit 1
fi

header_str=$(echo "$1" | sed 's/#/\\#/g')
shift 1

for FILE in "$@"; do
    eval "echo ${header_str}"
    cat "$FILE"
done
