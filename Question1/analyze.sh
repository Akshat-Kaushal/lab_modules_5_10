#!/bin/bash

# analyze.sh: accepts exactly one argument and checks if it's a file or directory.

if [ "$#" -ne 1 ]; then
  echo "Error: Please provide exactly ONE path as an argument."
  echo "Usage: ./analyze.sh <file_or_directory>"
  exit 1
fi

path="$1"

if [ ! -e "$path" ]; then
  echo "Error: The path '$path' does not exist."
  exit 1
fi

if [ -f "$path" ]; then
  echo "It is a FILE: $path"
  echo "Lines, Words, Characters:"
  wc "$path"

elif [ -d "$path" ]; then
  echo "It is a DIRECTORY: $path"
  total_files=$(find "$path" -maxdepth 1 -type f | wc -l)
  txt_files=$(find "$path" -maxdepth 1 -type f -name "*.txt" | wc -l)
  echo "Total files in directory: $total_files"
  echo "Total .txt files in directory: $txt_files"
else
  echo "Error: '$path' is not a regular file or directory."
  exit 1
fi
