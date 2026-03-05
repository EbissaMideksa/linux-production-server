#!/bin/bash
# SSH is the primary access method to servers and must be secured using OpenSSH.

# Create file:
# scripts/ssh-hardening.sh

# --------------------------------------
# SSH Hardening Script
# --------------------------------------
# This script applies security best
# practices to the SSH server configuration.
#
# Changes applied:
# - Disable root login
# - Disable password authentication
# - Require SSH key authentication
#
# These changes protect the server from
# brute-force attacks and unauthorized access.
# --------------------------------------

set -e

# Define SSH configuration file location
SSHD_CONFIG="/etc/ssh/sshd_config"

echo "Starting SSH hardening..."

# Create backup of SSH configuration
# This allows rollback if configuration fails
echo "Creating backup of SSH configuration..."
sudo cp $SSHD_CONFIG ${SSHD_CONFIG}.backup

# Disable root login
# Root access over SSH is dangerous because
# attackers always target the root account.
echo "Disabling root SSH login..."
sudo sed -i 's/#PermitRootLogin yes/PermitRootLogin no/' $SSHD_CONFIG

# Disable password authentication
# Forces users to authenticate using SSH keys.
echo "Disabling password authentication..."
sudo sed -i 's/#PasswordAuthentication yes/PasswordAuthentication no/' $SSHD_CONFIG

# Restart SSH service to apply configuration changes
echo "Restarting SSH service..."
sudo systemctl restart ssh

echo "SSH hardening completed successfully."