# && 'and' operator :-
# it worked when both conditions work are true, if anyone is false then else will work

# condition1 && condition2

# || or operator :-  

# if any condition is true then it will act as true.

read -p "What is your age? " age
read -p " Your country: " country

if [[ $age -ge 18 ]] && [[ $country == "india" ]]
then
  echo "You can vote"
else
  echo "You can't vote"
fi

#Use of multi operator
# cond1 && cond2 || cond3

[[ $age -ge 18 ]] && echo "Adult" || echo "Minor" 

