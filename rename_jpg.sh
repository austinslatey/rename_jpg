#!/bin/bash

# Usage: ./rename_jpgs.sh /path/to/main/folder

# Dir path
MAIN_DIR="/c/Users/your/directory/path/"

# Check if the main directory exists
if [ ! -d "$MAIN_DIR" ]; then
    echo "Directory $MAIN_DIR does not exist."
    exit 1
fi

# Enable case-insensitive matching for .jpg and .JPG
shopt -s nocaseglob

# Iterate through each subfolder in the main directory
for SUBDIR in "$MAIN_DIR"/*; do
    if [ -d "$SUBDIR" ]; then
        echo "Processing subfolder: $SUBDIR"
        
        # Iterate through each .jpg file in the subfolder
        for FILE in "$SUBDIR"/*.jpg; do
            if [ -f "$FILE" ]; then
                # Get the base name without extension
                BASENAME=$(basename "$FILE" .jpg)
                
                # New filename: original base + custom-handle + .jpg
                NEWNAME="${SUBDIR}/${BASENAME}-your-handle.jpg"
                
                # Rename the file
                mv "$FILE" "$NEWNAME"
                echo "Renamed $FILE to $NEWNAME"
            fi
        done
    fi
done

# Disable case-insensitive matching
shopt -u nocaseglob

echo "Renaming complete."