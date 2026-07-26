#!/bin/bash

<< disclaimer
This is just for infotainment purpose
disclaimer

read -p "Enter your lover: " girl
read -p "Enter your loyalty percentage: " percent

if [[ $bandi == "wife" ]];
then
  echo "You are loyal"
elif [[ $percent -ge 100 ]];
then
  echo "you are loyal."
else
  echo "You are not loyal"
fi


read -p "Enter your computer marks: " mark

if [[ $mark -ge 60 ]]
then 
  echo "You got First Division."
elif [[ $mark -ge 50 ]]
then
  echo "You got Second Division."
else
  echo "FAIL..."
fi
