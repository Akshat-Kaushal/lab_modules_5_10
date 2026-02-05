#!/bin/bash

file="marks.txt"

if [ ! -r "$file" ]; then
  echo "Error: marks.txt not found or not readable."
  exit 1
fi

failed_one=0
passed_all=0

echo "Students who failed in exactly ONE subject:"
while IFS=',' read -r roll name m1 m2 m3; do
  roll=$(echo "$roll" | xargs)
  name=$(echo "$name" | xargs)
  m1=$(echo "$m1" | xargs)
  m2=$(echo "$m2" | xargs)
  m3=$(echo "$m3" | xargs)

  fail_count=0
  [ "$m1" -lt 33 ] && fail_count=$((fail_count+1))
  [ "$m2" -lt 33 ] && fail_count=$((fail_count+1))
  [ "$m3" -lt 33 ] && fail_count=$((fail_count+1))

  if [ "$fail_count" -eq 1 ]; then
    echo "$roll - $name"
    failed_one=$((failed_one+1))
  fi
done < "$file"

echo ""
echo "Students who passed in ALL subjects:"
while IFS=',' read -r roll name m1 m2 m3; do
  roll=$(echo "$roll" | xargs)
  name=$(echo "$name" | xargs)
  m1=$(echo "$m1" | xargs)
  m2=$(echo "$m2" | xargs)
  m3=$(echo "$m3" | xargs)

  if [ "$m1" -ge 33 ] && [ "$m2" -ge 33 ] && [ "$m3" -ge 33 ]; then
    echo "$roll - $name"
    passed_all=$((passed_all+1))
  fi
done < "$file"

echo ""
echo "Count Summary:"
echo "Failed in exactly ONE subject: $failed_one"
echo "Passed in ALL subjects: $passed_all"
