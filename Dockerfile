# Stage 1: Build frontend
FROM node:18 AS frontend

WORKDIR /app

COPY package*.json ./
RUN npm ci

COPY . .
RUN npm run production


# Stage 2: Laravel PHP application
FROM php:8.0.28-apache

RUN sed -i \
    -e 's|^# deb http://snapshot.debian.org/archive/debian/20230522T000000Z bullseye main|deb [check-valid-until=no] http://snapshot.debian.org/archive/debian/20230522T000000Z bullseye main|' \
    -e 's|^deb http://deb.debian.org/debian bullseye main|# deb http://deb.debian.org/debian bullseye main|' \
    -e 's|^# deb http://snapshot.debian.org/archive/debian-security/20230522T000000Z bullseye-security main|deb [check-valid-until=no] http://snapshot.debian.org/archive/debian-security/20230522T000000Z bullseye-security main|' \
    -e 's|^deb http://deb.debian.org/debian-security bullseye-security main|# deb http://deb.debian.org/debian-security bullseye-security main|' \
    -e 's|^# deb http://snapshot.debian.org/archive/debian/20230522T000000Z bullseye-updates main|deb [check-valid-until=no] http://snapshot.debian.org/archive/debian/20230522T000000Z bullseye-updates main|' \
    -e 's|^deb http://deb.debian.org/debian bullseye-updates main|# deb http://deb.debian.org/debian bullseye-updates main|' \
    /etc/apt/sources.list \
    && apt-get update \
    && apt-get install -y --no-install-recommends \
        unzip \
        libpng-dev \
        libjpeg62-turbo-dev \
        libfreetype6-dev \
        libzip-dev \
        libonig-dev \
        libicu-dev \
        libcurl4-openssl-dev \
        libxml2-dev \
    && docker-php-ext-configure gd \
        --with-freetype \
        --with-jpeg \
    && docker-php-ext-install -j"$(nproc)" \
        gd \
        pdo_mysql \
        mbstring \
        bcmath \
        zip \
        intl \
        curl \
        xml \
        opcache \
    && a2enmod rewrite \
    && rm -rf /var/lib/apt/lists/*

# Install Composer
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

WORKDIR /var/www/html

# Install Laravel dependencies
COPY composer.json composer.lock ./

RUN composer install \
    --no-dev \
    --no-interaction \
    --prefer-dist \
    --optimize-autoloader \
    --no-scripts

# Copy application source
COPY . .

# Copy compiled frontend assets
COPY --from=frontend /app/public ./public

# Configure Apache document root
RUN sed -ri \
    's!DocumentRoot /var/www/html!DocumentRoot /var/www/html/public!g' \
    /etc/apache2/sites-available/000-default.conf \
    && printf '<Directory /var/www/html/public>\nAllowOverride All\nRequire all granted\n</Directory>\n' \
    > /etc/apache2/conf-available/laravel.conf \
    && a2enconf laravel

# Set Laravel permissions
RUN mkdir -p \
    storage/framework/cache/data \
    storage/framework/sessions \
    storage/framework/views \
    storage/logs \
    bootstrap/cache \
    && chown -R www-data:www-data storage bootstrap/cache \
    && chmod -R 775 storage bootstrap/cache

EXPOSE 80

CMD ["apache2-foreground"]
