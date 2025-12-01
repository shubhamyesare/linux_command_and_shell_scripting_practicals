#!/bin/bash
#30 nov 2025
#Owner: Shubham Yesare
add() {
    result=$(( $1 + $2 ))
    echo "Sum is: $result"
}

add $1 $1
