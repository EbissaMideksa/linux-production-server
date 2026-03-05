#!/bin/bash

# The firewall controls incoming traffic using UFW.

# Create file:
# scripts/firewall-setup.sh

# --------------------------------------
# Firewall Setup Script
# --------------------------------------
# Configures UFW firewall with secure
# default rules suitable for production
# web servers.
#
# Rules:
# - Deny all incoming traffic by default
# - Allow outgoing traffic
# - Allow SSH access
# - Allow HTTP and HTTPS
# --------------------------------------

set -e

echo "Starting firewall configuration..."

# Set default policies
# Deny incoming connections unless explicitly allowed
sudo ufw default deny incoming

# Allow outgoing traffic
sudo ufw default allow outgoing

# Allow SSH access (port 22)
# Important: enable this BEFORE activating firewall
echo "Allowing SSH access..."
sudo ufw allow ssh

# Allow HTTP traffic
echo "Allowing HTTP traffic..."
sudo ufw allow 80

# Allow HTTPS traffic
echo "Allowing HTTPS traffic..."
sudo ufw allow 443

# Enable firewall
echo "Enabling firewall..."
sudo ufw --force enable

# Display firewall status
echo "Firewall status:"
sudo ufw status verbose

echo "Firewall configuration completed."