#!/bin/bash


# to read csv file
while IFS="," read id name age
do
  echo "Id is $id"
  echo "name is $name"
  echo "age is $age"
done < test.csv

# to stop printing 1st line

cat test.csv | awk 'NR!=1 {print}' | while IFS="," read id name age
do
  echo "Id here is $id"
  echo "Name here is $name"
  echo "Age is $age"
done
