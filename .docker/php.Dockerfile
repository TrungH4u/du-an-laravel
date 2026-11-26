FROM php:8.3-fpm

ARG UID=1000
ARG GID=1000

# Thư viện hệ thống + extension PHP mà Laravel cần
RUN apt-get update && apt-get install -y \
        git unzip zip curl \
        libzip-dev libpng-dev libonig-dev libxml2-dev libicu-dev \
    && docker-php-ext-install pdo_mysql mbstring zip exif pcntl bcmath gd intl \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# Cài Composer
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

# Tạo user trùng UID với user trên máy host để tránh lỗi phân quyền file
RUN groupadd -g ${GID} dev && useradd -u ${UID} -g dev -m dev

WORKDIR /var/www/html
USER dev
