# limistah's APK Repository

Official APK repository for packages by limistah, for Alpine Linux.

## Available Packages

- **heimdal** - Universal dotfile and system configuration manager
  - Version: 1.0.0
  - Repository: https://github.com/limistah/heimdal
  - Documentation: https://github.com/limistah/heimdal#readme

## Quick Setup

```bash
# Add the repository (unsigned - for testing)
echo "https://limistah.github.io/apk-repo/stable" | sudo tee -a /etc/apk/repositories

# Update package index
sudo apk update

# Install packages (example: heimdal)
sudo apk add heimdal --allow-untrusted
```

## Automated Setup

Use the setup script to automatically add the repository:

```bash
wget -qO- https://limistah.github.io/apk-repo/setup.sh | sudo sh
```

After running the setup script, install any package:

```bash
sudo apk add <package-name> --allow-untrusted
```

## About

This repository is hosted on GitHub Pages and provides the latest stable releases of packages by limistah for Alpine Linux.

## Supported Architectures

- x86_64 (amd64)

## Supported Alpine Versions

- Alpine 3.14+
- Edge

## Manual Package Installation

If you prefer not to add the repository, download and install packages directly:

```bash
# Example for heimdal
wget https://github.com/limistah/heimdal/releases/download/v1.0.0/heimdal-1.0.0-r0.apk
sudo apk add --allow-untrusted heimdal-1.0.0-r0.apk
```

## Upgrading Packages

```bash
sudo apk update && sudo apk upgrade
```

To upgrade a specific package:

```bash
sudo apk update && sudo apk upgrade <package-name>
```

## Uninstalling

To remove a package:

```bash
sudo apk del <package-name>
```

To remove the repository, edit `/etc/apk/repositories` and delete the line:
```
https://limistah.github.io/apk-repo/stable
```

## Repository Structure

```
stable/
└── x86_64/
    ├── APKINDEX.gz              # Package index
    └── <package-name>-*.apk     # Package files
```

## Note on Package Signing

Currently, this repository is unsigned. For production use, you need to use `--allow-untrusted` or add the repository as trusted. Future versions will include GPG signing.
