#!/bin/bash

if [ $# -ne 3]; then
    echo "Использование: $0 <директория> <что_искать> <на_что_заменить>"
    exit 1
fi

DIR=$1
SEARCH=$2
REPLACE=$3

find "$DIR" -type f -name "*.txt" -exec sed -i "s/${SEARCH}/${REPLACE}/g" {} +

echo "Замена '$SEARCH' на '$REPLACE' завершена в $DIR"