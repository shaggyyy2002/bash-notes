#! /bin/bash

# Calculator

echo "---------------------"
echo "Welcome! To the calculator app"
echo "---------------------"

read -p "What Operator you want to use (add, subs, mul, div): " OPS

add() {
    let a=$1+$2
    echo "Your ans is: $a"
}
subs() {
    let a=$1-$2
    echo "Your ans is: $a"
}
mul() {
    let a=$1*$2
    echo "Your ans is: $a"
}
div() {
    let a=$1/$2
    echo "Your ans is: $a"
}

read -p "Enter num1: " NUM1
read -p "Enter num2: " NUM2

if [[ "$OPS" == "add" ]]; then
    add $NUM1 $NUM2
elif [[ "$OPS" == "subs" ]]; then
    subs $NUM1 $NUM2 
elif [[ "$OPS" == "mul" ]]; then
    mul $NUM1 $NUM2
elif [[ "$OPS" == "div" ]]; then
    div $NUM1 $NUM2  
else
    echo "Invalid format"
fi                 