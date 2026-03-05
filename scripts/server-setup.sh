#!/bin/bash

# Exit immediately if a command fails.
# This prevents partial configuration that could break the system.
set -e

# --------------------------------------
# Production Linux Server Setup Script
# --------------------------------------
# This script prepares a Linux server for
# production environments by installing
# essential administration and security tools.
#
# Tasks performed:
# 1. Update system packages
# 2. Install essential utilities
# 3. Install security tools
#
# Author: DevOps Lab
# --------------------------------------

echo "Starting production server setup..."

# Update package lists from repositories
echo "Updating package index..."
sudo apt update

# Upgrade installed packages to latest versions
echo "Upgrading installed packages..."
sudo apt upgrade -y

# Install essential system administration tools
# curl        -> used for HTTP requests and APIs
# wget        -> file downloads
# git         -> version control
# vim         -> terminal editor
# htop        -> system resource monitor
# net-tools   -> networking utilities
# unzip       -> archive extraction
echo "Installing essential utilities..."

sudo apt install -y \
    curl \
    wget \
    git \
    vim \
    htop \
    net-tools \
    unzip

# Install security and firewall tools
# fail2ban -> blocks brute force attacks
# ufw      -> firewall manager
echo "Installing security tools..."

sudo apt install -y \
    fail2ban \
    ufw

# Display installed versions for verification
echo "Verifying installations..."

git --version
curl --version

echo "Base server setup completed successfully."

# Make executable:

# chmod +x scripts/server-setup.sh
# Run the script:
# ./scripts/server-setup.sh
