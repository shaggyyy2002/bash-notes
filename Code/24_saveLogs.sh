#! /bin/bash

set -x 

ping -c 1 www.google.com >> redirect.log
echo "Logs recorded succesfully"