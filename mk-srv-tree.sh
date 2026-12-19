#!/bin/bash

# Check for root privileges (whether EUID is 0)
if [ "$EUID" -ne 0 ]; then
  echo "Error: This script must be run with sudo or as root."
  exit 1
fi

BASE_DIR="/srv/www"

echo "Creating directory structure..."
mkdir -p "$BASE_DIR"/{app,static,media,cache}

echo "Creating app and static files..."
# touch "$BASE_DIR/app/index.js"
# touch "$BASE_DIR/static"/{style.css,main.js}
echo 'This is a dummy index.js file.' >> "$BASE_DIR/app/index.js"
echo 'This is a dummy style.css file.' >> "$BASE_DIR/static/style.css"
echo 'This is a dummy main.js file.' >> "$BASE_DIR/static/main.js"

echo "Creating cache files..."
fallocate -l 2G "$BASE_DIR/cache/data.cache"
fallocate -l 1G "$BASE_DIR/cache/session.cache"

echo "Creating image files..."
fallocate -l 10M "$BASE_DIR/media/image1.jpg"
fallocate -l 20M "$BASE_DIR/media/image2.jpg"

echo "Creating large video files..."
fallocate -l 12G "$BASE_DIR/media/movie1.mp4"
fallocate -l 13G "$BASE_DIR/media/movie2.mp4"

echo "Checking and creating the web-server system account..."
if ! id "web-server" &> /dev/null; then
    useradd -r -s /sbin/nologin web-server
fi

echo "Updating ownership..."
chown -R web-server:web-server "$BASE_DIR"

echo "Done: Virtual web service environment setup is complete."
