#!/bin/bash

# import file as names

name="/home/rudra/Bash_Scripting/day02/names.txt"

for nam in $(cat $name)
do 
  echo "Available names are ${nam}"
done

