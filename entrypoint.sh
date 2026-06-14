#!/bin/bash
set -e

echo "=> Cloning the latest version of u360gts master branch..."
git clone --recursive https://github.com/raul-ortega/u360gts.git /tmp/u360gts

cd /tmp/u360gts

echo "=> Starting firmware compilation..."
make

echo "=> Compilation finished successfully."

# Check if the output directory (the mounted volume) exists
if [ -d "/output" ]; then
    echo "=> Copying generated binaries to your local folder..."
    
    # Find any .hex, .bin, or .elf files inside the 'obj' folder and copy them to /output
    if [ -d "obj" ]; then
        find obj -type f \( -name "*.hex" -o -name "*.bin" -o -name "*.elf" \) -exec cp {} /output/ \;
        echo "=> Process completed! The firmware files are now available in your local directory."
    else
        echo "Warning: The 'obj' directory was not found. No binaries copied."
    fi
else
    echo "=> [Error] No mounted volume detected at /output. Generated files will be lost when the container exits."
fi
