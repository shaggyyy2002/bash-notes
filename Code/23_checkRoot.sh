#! /bin/bash

if [[ $UID -eq 0 ]]; then   
    echo "You are a Root User"
else
    echo "You are not a Root User"
fi    