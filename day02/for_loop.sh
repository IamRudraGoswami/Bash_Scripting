#!/bin/bash

# Let's understand for loops

<< comment
$1 is argument 1 which is folder name
$2 is start range
$3 is end range

comment

for ((i=$2 ; i<=$3; i++));
do
  echo "${i} hi $i. $1 "
done

for i in 1 2 3 4 5 6 7 8
do
  echo "Number is $i"
done

for name in Raja Ram Mohan Rai
do
  echo "$name"
done

for p in {1..20}
do
  echo "$p"
done

myArray =( 1 2 3 4 hi hellow )

length = ${#myArray[*]}

for (( i=0; i<length; i++ ))
do
  echo "Value of array is ${myArray[$i]}"
done
