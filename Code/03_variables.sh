#! /bin/bash

age=23
name="Nitin"
city="Mumbai"
echo "My name is $name, I live in $city. My age is $age."

# The output name will be updated to "Paul"
name="Paul"
echo "My name is $name"

# To store the output of variables
HOSTNAME=$(hostname)
echo "You are currently on $HOSTNAME"

# Constant variable
readonly COLLEGE_NAME="A.C Patil College"
echo "College Name: $COLLEGE_NAME"