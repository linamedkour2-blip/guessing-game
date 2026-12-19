#!/bin/bash

# Function to count files in the current directory
count_files() {
    find . -maxdepth 1 -type f | wc -l
}

# Store the number of files
readonly number_of_files=$(count_files)

# Welcome message
echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

# Initial guess
guess=-1

# Repeat until the correct answer is found
while [ "$guess" -ne "$number_of_files" ]
do
    echo "Enter your guess:"
    read guess

    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
        echo "Please enter a valid number."
        guess=-1

    elif [ "$guess" -lt "$number_of_files" ]; then
        echo "Your guess is too low. Try again!"

    elif [ "$guess" -gt "$number_of_files" ]; then
        echo "Your guess is too high. Try again!"
    fi
done

echo "Congratulations! You guessed correctly!"
