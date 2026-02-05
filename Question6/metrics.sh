#!/bin/bash

file="input.txt"

if [ ! -r "$file" ]; then
  echo "Error: input.txt not found."
  exit 1
fi

words=$(tr -cs 'A-Za-z' '\n' < "$file" | tr 'A-Z' 'a-z')

longest=$(echo "$words" | awk '{ if(length($0) > max){max=length($0); word=$0} } END{print word}')
shortest=$(echo "$words" | awk 'NR==1{min=length($0); word=$0} { if(length($0) < min){min=length($0); word=$0} } END{print word}')
average=$(echo "$words" | awk '{sum+=length($0); count++} END{printf "%.2f", sum/count}')
unique=$(echo "$words" | sort | uniq | wc -l)

echo "Longest word: $longest"
echo "Shortest word: $shortest"
echo "Average word length: $average"
echo "Total unique words: $unique"
