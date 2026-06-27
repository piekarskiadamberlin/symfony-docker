#!/bin/bash
set -e

# Path to the symfony application inside the container
APP_DIR="/var/www/symfony"

# Check if the directory is empty or if the 'src' directory is missing
if [ -z "$(ls -A $APP_DIR)" ] || [ ! -d "$APP_DIR/src" ]; then
    echo "App directory is empty or 'src' folder is missing. Installing/Restoring Symfony..."
    
    # We use temporary directory because 'symfony new' requires the directory to be empty or non-existent
    # but $APP_DIR is a mount point.
    TEMP_DIR="/tmp/symfony_new"
    mkdir -p $TEMP_DIR
    
    # Install Symfony (defaulting to web app if not specified, or use --webapp)
    # Using --no-git to avoid git conflicts with the host
    # We use composer directly to avoid symfony-cli issues with finding composer
    composer create-project symfony/skeleton $TEMP_DIR --no-interaction
    
    # Move files to the app directory
    cp -rp $TEMP_DIR/. $APP_DIR/
    
    # Clean up
    rm -rf $TEMP_DIR
    
    echo "Symfony installed successfully."
else
    echo "App directory contains 'src'. Skipping Symfony installation."
fi

# Set permissions
chown -R www-data:www-data $APP_DIR/var $APP_DIR/vendor 2>/dev/null || true

# Execute the original command (php-fpm)
exec "$@"
