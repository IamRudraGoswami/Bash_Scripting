#!/bin/bash

# myfile="/home/rudra/Bash_Scripting/day02/names.txt"

while read myfile
do
  echo $myfile
done < names.txt
