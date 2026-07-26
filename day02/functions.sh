#!/bin/bash

# create function - function definition

function is_loyal() { 
  read -p "Who is your wife: " wife
  read -p "and, your lover: " lover

  if [[ $wife == $lover ]]
  then
    echo "You are loyal."
  else
    echo "You are not loyal"
  fi
}

# call funtion
is_loyal
