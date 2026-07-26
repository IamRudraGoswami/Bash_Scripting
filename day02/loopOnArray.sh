#!/bin/bash

array=( 1 to 3 ka 4 ch 5 js 67 je)
length=${#array[*]}

for i in ${array[*]}
do
  echo "Elements in this array are: $i}"
done

# Another way

for ((i=0;i<$length;i++ ))
do
  echo "elements here are: ${array[$i]}"
done

