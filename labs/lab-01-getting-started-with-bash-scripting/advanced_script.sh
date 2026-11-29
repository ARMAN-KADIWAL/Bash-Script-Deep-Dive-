#!/bin/bash

# Advanced First Script with Variables
current_user=$(whoami)
current_date=$(date)

echo "Welcome to Bash Scripting!"
echo "User: $current_user"
echo "Date: $current_date"
echo "Your home directory is: $HOME"
echo "Your current working directory is: $(pwd)"
