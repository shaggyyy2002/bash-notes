#! /opt/homebrew/bin/bash

read -p "What is your Age? " AGE
read -p "Your Country " COUNTRY

COUNTRY=${COUNTRY^^}

if [[ $AGE -ge 18 ]] && [[ "$COUNTRY" == "INDIA" ]] ; then 
    echo "You can vote now."
elif [[ $AGE -lt 18 ]] || [[ "$COUNTRY" != "INDIA" ]]; then 
    echo "You cant vote now."
else
    echo "Enter Valid Age"
fi    