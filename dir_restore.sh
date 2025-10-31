#!/data/data/com.termux/files/usr/bin/bash

# Directory Restore Script for Termux
# Usage: ./dir_restore.sh

HOME_DIR="/data/data/com.termux/files/home"
PARENT_DIR="/data/data/com.termux/files"

echo "Restoring permissions for Termux directory tree..."

# Step 1: Restore home directory
echo "Restoring: $HOME_DIR"
chmod -R 755 "$HOME_DIR"

# Step 2: Restore parent directory
echo "Restoring: $PARENT_DIR"
chmod -R 755 "$PARENT_DIR"

# Step 3: Restore sibling directories
echo "Restoring sibling directories under $PARENT_DIR..."
for sibling in "$PARENT_DIR"/*; do
  chmod -R 755 "$sibling"
done

echo "Directory access restored."
