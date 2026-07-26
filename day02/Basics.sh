#!/bin/bash

# this symbol is used for single line comment.

<< comment

here, we are writing multi line comment.
nothing will work
under this section.
comment

name="Rudra Goswami."           # use of variables

echo " My name is $name. Date is $(date)"

# take input from user -   use read :-

read -p "Enter your father name: " fname
echo "Your father name is ${fname}"

# Learn Arguments :-

echo "your arguments are $0 (it is file name or 0th argument), $1, and $2"
echo "Type your arguments with filename to print."
