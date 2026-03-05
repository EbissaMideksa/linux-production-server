
#!/bin/bash

# Remove broken Certbot repository
sudo rm -f /etc/apt/sources.list.d/certbot-ubuntu-certbot-noble.list

# Update package list
sudo apt update