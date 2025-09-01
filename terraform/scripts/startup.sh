#!/bin/bash

# Update the package list and install necessary packages
apt-get update
apt-get install -y nodejs npm

# Install PM2 to manage the Node.js application
npm install -g pm2

# Clone the application repository (replace with your repository URL)
git clone https://github.com/yourusername/your-nextjs-todo-app.git /var/www/todo-app

# Navigate to the application directory
cd /var/www/todo-app

# Install application dependencies
npm install

# Build the Next.js application
npm run build

# Start the application using PM2
pm2 start npm --name "nextjs-todo-app" -- start

# Enable PM2 to start on boot
pm2 startup
pm2 save

# Clean up
apt-get clean
rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*