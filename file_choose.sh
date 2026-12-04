#!/bin/bash

while true; do
    echo "========================================"
    echo "      file choose                       "
    echo "========================================"
    echo "1. Create a file "
    echo "2. Create a directory "
    echo "3. List directory contents "
    echo "4. Organize files by exteion "
    echo "5. Move or rename a file "
    echo "6. Delete a file with conirmation "
    echo "7. Exit"
    read -p "Choose an option [1-7]: " choice
    echo ""

    case $choice in
        1)
            read -p "Enter the file name to create: " filename
           # if ["$filename"]; then
		    touch "$filename"
	    #else
		#echo "File name cannot be empty."
		#fi
	    ;;
        2)
            read -p "Enter the directory name to create: " dirname
	    mkdir -p "$dirname"
	    ;;
        3)
            echo "Directory contents"
            ls -lh
            ;;
        4)
            echo "Organizing files in current directory by extension..."
            find . "*.sh"
            ;;
        5)
            read -p "Enter the source file name/path: " src
            #if [ "$src" ]; then
                read -p "Enter the destination path or new name: " dest
                mv "$src" "$dest"
            #else
                echo "'$src' does not exist."
            #fi
            ;;
        6)
            read -p "Enter the file name to delete: " target
          #  if [ "$target" ]; then
                rm "$target"
            #else
             #   echo "Error: File '$target' not found."
            #fi
            ;;
         7)
            echo "Exiting from this. goodbye."
            exit 0
            ;;
    esac

done

