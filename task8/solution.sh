#!/bin/bash

if [ $# -ne 2 ]; then
    echo "Использование: $0 <директория_с_логами> <директория_архива>"
    exit 1
fi

LOG_DIR=$1
ARCHIVE_DIR=$2

mkdir -p "$ARCHIVE_DIR"

find "$LOG_DIR" -type f -name "*.log" -mtime +7 | while read file; do
    base=$(basename "$file")
    gzip -c "$file" > "$ARCHIVE_DIR/$base.gz"
done