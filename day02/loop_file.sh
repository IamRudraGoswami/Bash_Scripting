#!/bin/bash

# Getting value from a file names.txt

FILE="/home/rudra/Bash_Scripting/day02/names.txt"
for name in $(cat $FILE)
do
  echo "Name is $name"
done
