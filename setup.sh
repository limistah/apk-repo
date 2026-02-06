#!/bin/sh
# Setup script for Heimdal APK repository on Alpine Linux

set -e

echo "Setting up Heimdal APK repository for Alpine Linux..."

# Check if running on Alpine
if [ ! -f /etc/alpine-release ]; then
    echo "Error: This script is for Alpine Linux only."
    exit 1
fi

# Add repository
echo "Adding repository to /etc/apk/repositories..."
echo "https://limistah.github.io/apk-repo/stable" | tee -a /etc/apk/repositories

# Update package index
echo "Updating package index..."
apk update

# Install Heimdal
echo "Installing Heimdal..."
apk add heimdal --allow-untrusted

echo ""
echo "Heimdal installed successfully!"
echo "Run 'heimdal --version' to verify the installation."
echo ""
echo "Note: Package is currently unsigned. Use --allow-untrusted for updates."
