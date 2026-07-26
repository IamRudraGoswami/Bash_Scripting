#!/bin/bash

count=0
num=10


while [[ $count -le $num ]]
do
  echo "Value of count var is $count"
  let count++
done


while [[ $count -le $num ]]
do
  echo "Values are $count"
  (( count++ ))
done
