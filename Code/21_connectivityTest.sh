#!/bin/bash

read -p "What site you wanna check? " URL
ping -c 1 $URL
if [[ $? -eq 0 ]]; then
    echo "Connection Succesfull established"
else
    echo "Connection Not proper, Enter Correct URL or Check Internet Connection"    
fi    