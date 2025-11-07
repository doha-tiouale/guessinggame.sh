#!/usr/bin/env bash

function count_files {
    echo $(ls -1 | wc -l)
}

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"
echo "Enter your guess:"

correct=$(count_files)

guess=0

while [[ $guess -ne $correct ]]
do
    read guess
    if [[ $guess -lt $correct ]]
    then
        echo "Too low! Try again:"
    elif [[ $guess -gt $correct ]]
    then
        echo "Too high! Try again:"
    else
        echo "Congratulations! You guessed it right!"
        echo "There are indeed $correct files in this directory."
    fi
done
