# Sử dụng image PHP 8.2-fpm Alpine (nhẹ và tối ưu)
FROM php:8.2-fpm-alpine

# Cài đặt các extension PHP và tiện ích hệ thống cần thiết cho Laravel
RUN apk update && apk add \
    # Các tiện ích hệ thống
    git \
    curl \
    unzip \
    zip \
    libxml2-dev \
    # Các extension cần thiết cho Laravel
    libzip-dev \
    oniguruma-dev \
    # Các gói phụ thuộc cho pdo_mysql và gd
    mariadb-connector-c-dev \
    libpng-dev \
    libjpeg-turbo-dev \
    freetype-dev \
    # Xóa cache
    && rm -rf /var/cache/apk/*

# Cài đặt và kích hoạt các extension PHP
RUN docker-php-ext-install pdo_mysql opcache \
    # Kích hoạt các extension khác
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install gd \
    && docker-php-ext-install zip

# Cài đặt Composer
ENV COMPOSER_ALLOW_SUPERUSER 1
RUN curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/local/bin --filename=composer

# Đặt thư mục làm việc mặc định
WORKDIR /var/www/html