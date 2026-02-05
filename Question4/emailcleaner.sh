#!/bin/bash

infile="emails.txt"

if [ ! -r "$infile" ]; then
  echo "Error: emails.txt not found or not readable."
  exit 1
fi

# Valid email format: letters/digits@letters.com
grep -E '^[A-Za-z0-9]+@[A-Za-z]+\.com$' "$infile" > valid.txt
grep -Ev '^[A-Za-z0-9]+@[A-Za-z]+\.com$' "$infile" > invalid.txt

# Remove duplicates from valid.txt
sort valid.txt | uniq > temp.txt
mv temp.txt valid.txt

echo "Valid and invalid email files created."
