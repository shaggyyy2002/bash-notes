#! /opt/homebrew/bin/bash

# Working with Key Value Pairs

declare -A myArray
myArray=( [name]=Nitin [age]=24 [city]=Mumbai )

echo "Name is ${myArray[name]}"