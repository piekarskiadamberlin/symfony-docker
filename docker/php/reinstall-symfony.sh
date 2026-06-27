#!/bin/bash
set -e

# Path to the symfony application inside the container
APP_DIR="/var/www/symfony"

echo "WARNING: This will clear the $APP_DIR folder and reinstall Symfony."
echo "Press Ctrl+C to cancel or wait 5 seconds..."
sleep 5

echo "Clearing $APP_DIR..."
# Remove everything including hidden files, but keep the directory itself and mount points
# We exclude var, vendor, and any other potential mount points to avoid "Device or resource busy"
find $APP_DIR -mindepth 1 -not -path "$APP_DIR/vendor*" -not -path "$APP_DIR/var*" -delete

echo "Installing Symfony..."
# Use a temporary directory for installation because 'symfony new' needs an empty/non-existent dir
TEMP_DIR="/tmp/symfony_reinstall"
rm -rf $TEMP_DIR
mkdir -p $TEMP_DIR

# We use composer directly to avoid symfony-cli issues with finding composer
composer create-project symfony/skeleton $TEMP_DIR --no-interaction

# Move files to the app directory
# Use cp -a to preserve attributes and handle existing directories gracefully
# We use a subshell to avoid 'cp: cannot overwrite directory' errors for mount points
(cd $TEMP_DIR && cp -rp . $APP_DIR/)

# Clean up
rm -rf $TEMP_DIR

# Set permissions
chown -R www-data:www-data $APP_DIR/var $APP_DIR/vendor 2>/dev/null || true

echo "Symfony reinstalled successfully."
