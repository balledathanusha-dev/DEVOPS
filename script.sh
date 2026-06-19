#!/bin/bash

# Create a folder named backup if it doesn't already exist
mkdir -p backup

# Copy all .txt files in the current directory into the backup folder
# Using conditional to prevent error messages if no .txt files exist
if compgen -G "*.txt" > /dev/null; then
    cp *.txt backup/
else
    echo "No .txt files found to copy."
fi

# Display success message
echo "Backup completed successfully"
