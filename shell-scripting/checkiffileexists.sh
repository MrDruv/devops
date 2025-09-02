#!/bin/bash

FILE="hello.sh"
if [ -f "$FILE" ]; then
    echo "$FILE exists"
else
    echo "$FILE does not exits"
fi
echo "--------------------------" 

FILE1="sample.sh"

if [ -f "$FILE1" ]; then
    echo "$FILE1 exists"
else
    echo "$FILE1 does not exist"
fi
echo "--------------------------"
