#! /bin/bash

echo "Choose an Option: "
echo "a = too check the current date"
echo "b = too check all the files in the current folder"

read choice

case $choice in 
    a) 
        # can use multiple lines too
        echo "Todays Date is: "
        date
        echo "Thankyou.."
        ;;
    b) ls;;
    *) echo "Not a Valid Input"
esac    