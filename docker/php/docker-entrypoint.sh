#!/bin/bash
set -e

# Path to the symfony application inside the container
APP_DIR="/var/www/symfony"

# Check if the directory is empty or if the 'src' directory is missing
if [ -z "$(ls -A $APP_DIR)" ]; then
    echo "App directory is empty. Checking for GIT_REPO..."
    if [ ! -z "$GIT_REPO" ]; then
        echo "Cloning $GIT_REPO..."
        git clone "$GIT_REPO" "$APP_DIR"
    else
        echo "No GIT_REPO specified. Installing new Symfony skeleton..."
        TEMP_DIR="/tmp/symfony_new"
        mkdir -p $TEMP_DIR
        composer create-project symfony/skeleton $TEMP_DIR --no-interaction
        cp -rp $TEMP_DIR/. $APP_DIR/
        rm -rf $TEMP_DIR
    fi
elif [ ! -d "$APP_DIR/src" ] && [ ! -f "$APP_DIR/composer.json" ]; then
    echo "'src' folder and 'composer.json' are missing. Installing Symfony skeleton..."
    TEMP_DIR="/tmp/symfony_new"
    mkdir -p $TEMP_DIR
    composer create-project symfony/skeleton $TEMP_DIR --no-interaction
    cp -rp $TEMP_DIR/. $APP_DIR/
    rm -rf $TEMP_DIR
else
    echo "App directory already contains content. Skipping installation."
fi

# Always try to install dependencies if composer.json exists but vendor is missing
if [ -f "$APP_DIR/composer.json" ] && [ ! -d "$APP_DIR/vendor" ]; then
    echo "vendor directory missing. Running composer install..."
    composer install --no-interaction --optimize-autoloader
fi

# Set permissions
chown -R www-data:www-data $APP_DIR/var $APP_DIR/vendor 2>/dev/null || true

# Execute the original command (php-fpm)
exec "$@"
