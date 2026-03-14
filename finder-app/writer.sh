#!/bin/bash

if [ $# -ne 2 ]; then
    echo "[-] Invalid program arguments"
    echo "[+] Valid syntax: $0 <writefile> <writestr>"
    exit 1
fi

# check if folder exists
FOLDER="$(dirname $1)"
if [ ! -d "$FOLDER" ]; then
    mkdir -p "$FOLDER"
fi

echo "$2" > $1

if [ "$?" -ne 0 ]; then
    exit 1
fi

