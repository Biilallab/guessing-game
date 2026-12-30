
#!/bin/bash

# Function to count files
count_files() {
    find . -maxdepth 1 -type f | wc -l
}

# Get the correct number
correct=$(count_files)

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

# Keep asking until the answer is correct
while true
do
    read -p "Enter your guess: " guess

    if ! [[ "$guess" =~ ^[0-9]+$ ]]
    then
        echo "Please enter a valid number."
    elif [ "$guess" -lt "$correct" ]
    then
        echo "Your guess is too low!"
    elif [ "$guess" -gt "$correct" ]
    then
        echo "Your guess is too high!"
    else
        echo "Congratulations! You guessed correctly!"
        break
    fi
done
