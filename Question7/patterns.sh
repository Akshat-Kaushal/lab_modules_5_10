#!/bin/bash

if [ "$#" -ne 1 ]; then
  echo "Usage: ./patterns.sh <file>"
  exit 1
fi

file="$1"

> vowels.txt
> consonants.txt
> mixed.txt

tr -cs 'A-Za-z' '\n' < "$file" | tr 'A-Z' 'a-z' | while read word; do
  if [[ "$word" =~ ^[aeiou]+$ ]]; then
    echo "$word" >> vowels.txt
  elif [[ "$word" =~ ^[b-df-hj-np-tv-z]+$ ]]; then
    echo "$word" >> consonants.txt
  elif [[ "$word" =~ ^[b-df-hj-np-tv-z] && "$word" =~ [aeiou] ]]; then
    echo "$word" >> mixed.txt
  fi
done

echo "Pattern files created."
