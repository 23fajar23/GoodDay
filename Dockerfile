# ==========================================
# STAGE 1: FRONTEND BUILD
# ==========================================
FROM node:18-alpine AS frontend

WORKDIR /app

COPY package*.json ./
RUN npm ci

COPY . .
RUN npm run production


# ==========================================
# STAGE 2: LARAVEL PHP-FPM
# ==========================================
FROM php:8.0.28-fpm-alpine AS app

WORKDIR /var/www/html

RUN apk add --no-cache \
    icu-libs \
    libzip \
    freetype \
    libjpeg-turbo \
    libpng \
    libxml2 \
    curl \
    oniguruma \
    && apk add --no-cache --virtual .build-deps \
    $PHPIZE_DEPS \
    icu-dev \
    libzip-dev \
    freetype-dev \
    libjpeg-turbo-dev \
    libpng-dev \
    libxml2-dev \
    curl-dev \
    oniguruma-dev \
    && docker-php-ext-configure gd \
        --with-freetype \
        --with-jpeg \
    && docker-php-ext-install -j"$(nproc)" \
        bcmath \
        exif \
        gd \
        intl \
        mbstring \
        opcache \
        pcntl \
        pdo_mysql \
        xml \
        zip \
        curl \
    && apk del .build-deps

# Composer 2.2 for PHP 8.0 compatibility
COPY --from=composer:2.2 /usr/bin/composer /usr/bin/composer

# Install Laravel dependencies
COPY composer.json composer.lock ./

ENV COMPOSER_ALLOW_SUPERUSER=1

RUN composer install \
    --no-dev \
    --no-interaction \
    --prefer-dist \
    --no-progress \
    --no-scripts

# Copy Laravel source
COPY . .

# Copy compiled frontend assets
COPY --from=frontend /app/public ./public

# Generate optimized autoload and Laravel package discovery
RUN composer dump-autoload \
    --no-dev \
    --optimize \
    --no-interaction

# Laravel permissions
RUN mkdir -p \
    storage/framework/cache/data \
    storage/framework/sessions \
    storage/framework/views \
    storage/logs \
    bootstrap/cache \
    && chown -R www-data:www-data storage bootstrap/cache \
    && chmod -R 775 storage bootstrap/cache

EXPOSE 9000

CMD ["php-fpm"]


# ==========================================
# STAGE 3: NGINX
# ==========================================
FROM nginx:alpine AS nginx

COPY nginx/default.conf /etc/nginx/conf.d/default.conf

# Copy compiled Laravel public assets
COPY --from=frontend /app/public /var/www/html/public

EXPOSE 80
