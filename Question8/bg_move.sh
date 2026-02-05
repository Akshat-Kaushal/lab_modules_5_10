#!/bin/bash

if [ "$#" -ne 1 ]; then
  echo "Usage: ./bg_move.sh <directory>"
  exit 1
fi

dir="$1"
backup="$dir/backup"

mkdir -p "$backup"

echo "Main script PID: $$"

for file in "$dir"/*; do
  if [ -f "$file" ]; then
    mv "$file" "$backup/" &
    echo "Moved $(basename "$file") in background. PID: $!"
  fi
done

wait
echo "All background processes completed."
