#!/bin/bash
set -e

echo "=> Cloning the latest version of u360gts master branch..."
git clone --recursive https://github.com/raul-ortega/u360gts.git /tmp/u360gts

cd /tmp/u360gts

# Detect the number of CPU cores available in the system
CORES=$(nproc)
echo "=> Detected $CORES CPU cores."

# Set the parallel execution flag dynamically based on hardware capacity
if [ "$CORES" -gt 4 ]; then
    echo "=> System has more than 4 cores. Setting compilation to 4 parallel jobs (-j4)."
    MAKE_FLAGS="-j4"
else
    echo "=> System has 4 or fewer cores. Running standard sequential compilation."
    MAKE_FLAGS=""
fi

# Explicit list of all supported target platforms in the repository
TARGETS="BLUEPILL CC3D NAZE SPRACINGF3"
echo "=> Target platforms to build: $TARGETS"

# Loop through each target, clean previous artifacts, and compile
for TARGET in $TARGETS; do
    echo "--------------------------------------------------"
    echo "=> Compiling target: $TARGET"
    echo "--------------------------------------------------"
    
    # Clean previous builds to avoid conflicts or mixed binaries between targets
    make clean TARGET=$TARGET || true
    
    # Build the current target using the dynamic parallel flags
    make $MAKE_FLAGS TARGET=$TARGET
done

echo "--------------------------------------------------"
echo "=> All targets compiled successfully."

# Check if the host output directory (the mounted volume) is connected
if [ -d "/output" ]; then
    echo "=> Copying all generated binaries to your local folder..."
    
    # Recursively find any .hex, .bin, or .elf files inside 'obj' and transfer them to /output
    if [ -d "obj" ]; then
        find obj -type f \( -name "*.hex" -o -name "*.bin" -o -name "*.elf" \) -exec cp {} /output/ \;
        echo "=> Process completed! All firmware files are now available in your local directory."
    else
        echo "Warning: The 'obj' directory was not found. No binaries were copied."
    fi
else
    echo "=> [Error] No mounted volume detected at /output. Generated files will be lost when the container exits."
fi
