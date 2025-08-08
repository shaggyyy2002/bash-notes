#! /opt/homebrew/bin/bash

#for i in $(seq 1 6)
#for i in {1..6}
for i in 1 2 3 4 5 6
do 
    echo "The number is $i"
done

#String
for name in Raju Raman Roy
do 
    echo "The name is $name"
done    

#loop through files
for filename in /Users/nitingouda/Desktop/Bash-Notes/Code/*.sh
do 
    echo "$filename"
done    