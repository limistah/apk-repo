#!/bin/sh
# Setup script for limistah's APK repository on Alpine Linux

set -e

echo "Setting up limistah's APK repository for Alpine Linux..."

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

echo ""
echo "Repository added successfully!"
echo ""
echo "Available packages:"
echo "  - heimdal: Universal dotfile and system configuration manager"
echo ""
echo "To install a package, run:"
echo "  sudo apk add <package-name> --allow-untrusted"
echo ""
echo "Example:"
echo "  sudo apk add heimdal --allow-untrusted"
echo ""
echo "Note: Packages are currently unsigned. Use --allow-untrusted for installations."
