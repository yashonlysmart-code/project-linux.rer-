#!/bin/bash

echo "================================"
echo "       LINUXX BACKUP UTILITY"
echo "================================"

while true
do
    echo ""
    echo "1. Create Backup"
    echo "2. View Backups"
    echo "3. Restore Backup"
    echo "4. Exit"

    read -p "Enter your choice: " choice

    if [ "$choice" == "1" ]
    then
        echo ""
        read -p "Enter source folder path: " source

        if [ -d "$source" ]
        then
            mkdir -p "$HOME/LinuxX_Backups"

            name=$(basename "$source")
            time=$(date +%Y%m%d_%H%M%S)

            tar -czf "$HOME/LinuxX_Backups/${name}_${time}.tar.gz" -C "$(dirname "$source")" "$name"

            if [ $? -eq 0 ]
            then
                echo "Backup created successfully!"
            else
                echo "Backup creation failed!"
            fi

        else
            echo "Source folder does not exist!"
        fi

    elif [ "$choice" == "2" ]
    then
        echo ""
        echo "Available Backups:"

        if [ -d "$HOME/LinuxX_Backups" ]
        then
            if [ "$(ls -A "$HOME/LinuxX_Backups")" ]
            then
                ls -lh "$HOME/LinuxX_Backups"
            else
                echo "No backups found!"
            fi
        else
            echo "Backup folder does not exist!"
        fi

    elif [ "$choice" == "3" ]
    then
        echo ""
        if [ -d "$HOME/LinuxX_Backups" ]
        then
            ls "$HOME/LinuxX_Backups"

            read -p "Enter backup file name: " backup

            if [ -f "$HOME/LinuxX_Backups/$backup" ]
            then
                read -p "Enter destination folder: " destination

                if [ -d "$destination" ]
                then
                    tar -xzf "$HOME/LinuxX_Backups/$backup" -C "$destination"

                    if [ $? -eq 0 ]
                    then
                        echo "Backup restored successfully!"
                    else
                        echo "Restore failed!"
                    fi
                else
                    echo "Destination folder does not exist!"
                fi
            else
                echo "Backup file not found!"
            fi
        else
            echo "No backup directory found!"
        fi

    elif [ "$choice" == "4" ]
    then
        echo "Exiting Backup Utility..."
        break

    else
        echo "Invalid choice! Try again."
    fi

done

