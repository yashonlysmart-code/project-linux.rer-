#!/bin/bash

echo "================================"
echo "      LINUXX SECURITY CHECKER"
echo "================================"

while true
do
    echo ""
    echo "1. Check Current User"
    echo "2. List Logged-in Users"
    echo "3. Check File Permissions"
    echo "4. Check Listening Ports"
    echo "5. Check Sudo Privileges"
    echo "6. Exit"

    read -p "Enter your choice: " choice

    if [ "$choice" == "1" ]
    then
        echo ""
        echo "Current Logged-in User:"
        whoami

    elif [ "$choice" == "2" ]
    then
        echo ""
        echo "Logged-in Users:"
        who

    elif [ "$choice" == "3" ]
    then
        echo ""
        read -p "Enter file or directory path: " file

        if [ -e "$file" ]
        then
            echo "File Permission Details:"
            stat "$file"
        else
            echo "File or directory does not exist!"
        fi

    elif [ "$choice" == "4" ]
    then
        echo ""
        echo "Listening Network Ports:"

        if command -v ss > /dev/null 2>&1
        then
            ss -tuln
        else
            echo "SS command is not installed!"
        fi

    elif [ "$choice" == "5" ]
    then
        echo ""
        echo "Checking Sudo Privileges:"

        sudo -l

        if [ $? -eq 0 ]
        then
            echo "Sudo information displayed successfully!"
        else
            echo "Unable to check sudo privileges!"
        fi

    elif [ "$choice" == "6" ]
    then
        echo "Exiting Security Checker..."
        break

    else
        echo "Invalid choice! Try again."
    fi

done
