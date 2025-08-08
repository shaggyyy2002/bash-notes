#! /bin/bash

myArr=(1 2 3 "Hello World" Nitin)
echo "Array at index 0: ${myArr[0]}"
echo "Array at index 1: ${myArr[1]}"
echo "Array at index 2: ${myArr[2]}"
echo "Array at index 3: ${myArr[3]}"
echo "Array at index 4: ${myArr[4]}"

# to print all at once
echo "${myArr[*]}"

# Length of the Array
echo "Length of the Array: ${#myArr[*]}"

# Get Specific Values
echo "Range from 1: ${myArr[*]:1}"
echo "Range from 1 to 3: ${myArr[*]:1:3}"

# Add more values to array
myArr+=(5 6 Array Updated)
echo "Updated Array: ${myArr[*]}"