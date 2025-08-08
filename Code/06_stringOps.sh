#! /opt/homebrew/bin/bash

myVar="Hey, Nitin. How are you??"

myvarLength=${#myVar}
echo "Length of my var is: $myvarLength"

# Upper Case
echo "Upper Case: ${myVar^^}"

# Lower Case
echo "Lower Case: ${myVar,,}"

# Replace Word in String
replaced=${myVar/Nitin/Tom}
echo "Replacing Word ${replaced}"

# Slices
echo "String Sliced ${myVar:4:5}"