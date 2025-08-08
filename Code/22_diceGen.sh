#! /bin/bash

read -p "To roll the dice Type X: " BUTTON
if [[ "$BUTTON" == "X" ]] || [[ "$BUTTON" == "x" ]]; then
    echo "Rolling the dice......"
    NO=$(( $RANDOM % 6 + 1 ))
    echo "Your number on dice is $NO"
else
    echo "Please Enter X"
fi
