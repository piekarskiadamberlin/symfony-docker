FROM shinsenter/php:8.2-fpm

# Copy custom PHP configuration
COPY ./custom-php.ini /usr/local/etc/php/conf.d/
RUN chmod 644 /usr/local/etc/php/conf.d/custom-php.ini

# Enable PHP modules
RUN phpaddmod intl soap mysqli opcache intl yaml pdo_mysql bcmath curl xdebug

# Install Symfony CLI
RUN curl -sS https://get.symfony.com/cli/installer | bash \
    && mv /root/.symfony*/bin/symfony /usr/local/bin/symfony

# Copy Composer from official Composer image
COPY --from=composer:2.2 /usr/bin/composer /usr/local/bin/composer

# Update apt-get and install additional packages
RUN apt-get update && \
    apt-get upgrade -y && \
    apt-get install -y curl git unzip && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Ensure the directories exist before changing ownership
RUN mkdir -p /var/www/symfony/var/cache /var/www/symfony/var/log && \
    chown -R www-data:www-data /var/www/symfony/var/cache /var/www/symfony/var/log

# Add entrypoint and manual reinstall scripts
COPY docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh
COPY reinstall-symfony.sh /usr/local/bin/reinstall-symfony.sh
RUN chmod +x /usr/local/bin/docker-entrypoint.sh /usr/local/bin/reinstall-symfony.sh && \
    sed -i 's/\r$//' /usr/local/bin/docker-entrypoint.sh /usr/local/bin/reinstall-symfony.sh

ENTRYPOINT ["docker-entrypoint.sh"]
CMD ["php-fpm"]

WORKDIR /var/www/symfony

