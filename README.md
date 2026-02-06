# Heimdal APK Repository

Official APK repository for Heimdal - Universal dotfile and system configuration manager for Alpine Linux.

## Quick Setup

```bash
# Add the repository (unsigned - for testing)
echo "https://limistah.github.io/apk-repo/stable" | sudo tee -a /etc/apk/repositories

# Update package index
sudo apk update

# Install Heimdal
sudo apk add heimdal --allow-untrusted
```

## One-Line Installation

```bash
wget -qO- https://limistah.github.io/apk-repo/setup.sh | sudo sh
```

## About

This repository is hosted on GitHub Pages and provides the latest stable releases of Heimdal for Alpine Linux.

- **Repository:** https://github.com/limistah/heimdal
- **Issues:** https://github.com/limistah/heimdal/issues
- **Documentation:** https://github.com/limistah/heimdal#readme

## Supported Architectures

- x86_64 (amd64)

## Supported Alpine Versions

- Alpine 3.14+
- Edge

## Manual Installation

If you prefer not to add the repository:

```bash
wget https://github.com/limistah/heimdal/releases/download/v1.0.0/heimdal-1.0.0-r0.apk
sudo apk add --allow-untrusted heimdal-1.0.0-r0.apk
```

## Upgrading

```bash
sudo apk update && sudo apk upgrade heimdal
```

## Uninstalling

```bash
sudo apk del heimdal
# Remove repository from /etc/apk/repositories if desired
```

## Repository Structure

```
stable/
└── x86_64/
    ├── APKINDEX.gz          # Package index
    └── heimdal-1.0.0-r0.apk # Package file
```

## Note on Package Signing

Currently, this repository is unsigned. For production use, you need to use `--allow-untrusted` or add the repository as trusted. Future versions will include GPG signing.

## Building from Source

If you prefer to build from source on Alpine:

```bash
apk add --no-cache rust cargo git
git clone https://github.com/limistah/heimdal.git
cd heimdal
cargo build --release
sudo install -Dm755 target/release/heimdal /usr/bin/heimdal
```
