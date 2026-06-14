# Use official Ubuntu image as the base for the native compilation environment
FROM ubuntu:20.04

# Prevent interactive prompts during package installation
ENV DEBIAN_FRONTEND=noninteractive

# Install ARM toolchain and required build tools
RUN apt-get update && apt-get install -y \
    build-essential \
    gcc-arm-none-eabi \
    libnewlib-arm-none-eabi \
    git \
    make \
    cmake \
    python3 \
    && rm -rf /var/lib/apt/lists/*

# Create the directory where the user's volume will be mounted
RUN mkdir /output

# Copy the entrypoint script into the container and grant execution permissions
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

# Define the output volume to map with the host machine
VOLUME /output

# Execute the script that clones, compiles, and extracts the firmware on container startup
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
