#!/bin/bash

if [ $# -ne 2 ]; then
    echo "[-] Invalid program arguments"
    echo "[+] Valid syntax: $0 <filesdir> <searchstr>"
    exit 1
fi

if [ ! -d "$1" ]; then
    echo "Not a folder"
    exit 1
fi

# I use 2>/dev/null because I want to ignore all irrelevant data like strings from binaries and only focus on non-binary files
MATCHING_LINES="$(grep -Rn my_username . 2>/dev/null | wc -l)"
MATCHING_FILES="$(grep -Rn my_username . 2>/dev/null | awk -F: '{print $1}' | sort -u | wc -l)"

echo "The number of files are $MATCHING_FILES and the number of matching lines are $MATCHING_LINES"
