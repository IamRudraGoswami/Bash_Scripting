#!/bin/bash

# create function
create_directory() {
    mkdir demo
}

# error handling - to handle it use if else -

if ! create_directory; then
  echo "The code is being exited as the directory already existed."
  exit 1
fi

#create_directory

echo "This should not work because code is inturrupted."
