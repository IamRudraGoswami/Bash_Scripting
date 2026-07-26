#!bin/bash

# infinite loop

<<comment
while true
do
  echo "Hi Bro"
  sleep 2s
done
comment


# Another method - using for loop

for (( ;; ))
do
  echo "Hello, buddy"
  sleep 2s
done
