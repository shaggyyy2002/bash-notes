#! /bin/bash
 
name=( 1 2 3 Hello Hi )
length=${#name[*]}
for (( i=0;i<$length;i++ ))
do 
    echo "value of array is ${name[$i]}"
done    