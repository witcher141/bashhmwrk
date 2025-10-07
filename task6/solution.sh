#!/bin/bash

header=$(ps -u "$USER" -o pid,%mem,comm | head -1)

processes=$(ps -u "$USER" -o pid,%mem,comm | tail -n +2 | sort -k2 -nr)

echo "$header"
echo "$processes"