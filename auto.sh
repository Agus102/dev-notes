#!/bin/bash

TOTAL=60
FILES=("app.js" "notes.txt" "README.md")

for ((i=1; i<=TOTAL; i++))
do
  FILE=${FILES[$RANDOM % ${#FILES[@]}]}
  echo "// update $RANDOM $(date)" >> $FILE
  git add .
  git commit -m "update $i"
  sleep $((RANDOM % 10 + 5))
done
