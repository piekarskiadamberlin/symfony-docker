FROM shinsenter/php:8.2-unit-php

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

# Update apt-get and install additional packages (Python3 and pip3 included)
RUN apt-get update && \
    apt-get upgrade -y && \
    apt-get install -y \
    git \
    python3 \
    python3-pip \
    python3-pandas \
    python3-dotenv \
    python3-venv \
    python3-psycopg2 \
    vim \
    wget \
    wkhtmltopdf \
    weasyprint \
    fontconfig \
    curl && \
    # Install Node.js and npm
    curl -fsSL https://deb.nodesource.com/setup_18.x | bash - && \
    apt-get install -y nodejs && \
    # Install yarn
    npm install -g yarn && \
    # Clean up after installation to reduce image size
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Ensure the directories exist before changing ownership
RUN mkdir -p /var/www/symfony/var/cache /var/www/symfony/var/log && \
    chown -R www-data:www-data /var/www/symfony/var/cache /var/www/symfony/var/log


WORKDIR /var/www/symfony/public

