#!/bin/bash
if [ $# -ne 3 ]; then
    echo "Usage: $0 <num1> <operator> <num2>"
    exit 1
fi
num1=$1 # var for number 1
op=$2 # var for operation symbol
num2=$3 # var for number 2
case $op in
    +) result=$((num1 + num2)) ;;
    -) result=$((num1 - num2)) ;;
    \*) result=$((num1 * num2)) ;;
    /) if [ "$num2" -eq 0 ]; then
           echo "Error: division by zero"
           exit 1
       fi
       result=$((num1 / num2)) ;;
    ^) result=$((num1 ** num2)) ;;
    %) result=$((num1 % num2)) ;;
    /) result=$((num1 / num2)) ;;
    *) echo "Unsupported operator"; exit 1 ;;
esac
echo "Result: $result"
