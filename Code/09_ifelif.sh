#!/bin/bash

read -p "Enter Your Password: " PASSWORD
if [ "$PASSWORD" == "NITIN" ]; then 
    echo "Login Successfully"
else
    echo "Please Check you password again!"
fi


# ---- 

read -p "Enter your Marks: " MARKS
if [[ $MARKS -gt 80 ]]; then 
    echo "FIRST DIVISION. Congratulations!!"
elif [[ $MARKS -ge 60 ]]; then
    echo "SECOND DIVISION."
elif [[ $MARKS -lt 40 ]]; then 
    echo "FAILED."  
else 
    echo "3rd DIVISION"      
fi



