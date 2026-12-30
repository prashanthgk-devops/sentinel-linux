#!/bin/bash

# Simple EC2 bootstrap script for Ubuntu
# Installs and starts Nginx with a custom status page

sudo apt update -y
sudo apt install -y nginx

sudo systemctl enable nginx
sudo systemctl start nginx

echo "<h1>Sentinel-Linux EC2 Server is Live - Prashanth G K</h1>" | sudo tee /var/www/html/index.html

systemctl status nginx --no-pager
