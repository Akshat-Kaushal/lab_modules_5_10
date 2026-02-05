#!/bin/bash

dirA="dirA"
dirB="dirB"

if [ ! -d "$dirA" ] || [ ! -d "$dirB" ]; then
  echo "Error: Both dirA and dirB must exist."
  exit 1
fi

echo "Files only in dirA:"
comm -23 <(ls -1 "$dirA" | sort) <(ls -1 "$dirB" | sort)

echo ""
echo "Files only in dirB:"
comm -13 <(ls -1 "$dirA" | sort) <(ls -1 "$dirB" | sort)

echo ""
echo "Common files content comparison:"
for file in $(comm -12 <(ls -1 "$dirA" | sort) <(ls -1 "$dirB" | sort)); do
  if cmp -s "$dirA/$file" "$dirB/$file"; then
    echo "$file: SAME content"
  else
    echo "$file: DIFFERENT content"
  fi
done
