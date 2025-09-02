#!/bin/bash
echo "===================================="
echo "     Bash Operators Cheat Sheet     "
echo "===================================="


echo "Numeric Comparisons"

echo "
-eq : equal to ( [ 5 -eq 5 ] )
-ne : not equal to ( [ 5 -ne 3 ] )
-lt : less than ( [ 3 -lt 5 ] )
-le : less or equal ( [ 3 -le 3 ] )
-gt : greater than ( [ 7 -gt 5 ] )
-ge : greater/equal ( [ 5 -ge 5 ] )
"

echo "------------------------------------"
echo "String Comparisons"

echo "
= or == : equal to ( [ "$a" = "hi" ] )
!= : not equal ( [ "$a" != "bye" ] )
-z : string empty ( [ -z "$a" ] )
-n : string not empty ( [ -n "$a" ] )
File Test Operators
-f : file exists and is a regular file ( [ -f file.txt ] )
-d : directory exists ( [ -d /home/user ] )
-e : file or dir exists ( [ -e something ] )
-r : file is readable ( [ -r file.txt ] )
-w : file is writable ( [ -w file.txt ] )
-x : file is executable ( [ -x script.sh ] )
-s : file exists and not empty ( [ -s file.txt ] )
"
echo "-------------------------------------"

echo "Logical Operators"
echo "
&& : AND ( [ -f file ] && [ -r file ] )
|| : OR ( [ -f file ] || [ -d file ] )
! : NOT ( [ ! -f file ] )
"
