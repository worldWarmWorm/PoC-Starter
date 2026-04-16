FROM phpdockerio/php:8.3-fpm

ENV PHP_MEMORY_LIMIT=1G
ARG XDEBUG_PORT

RUN apt-get update && apt-get install -y \
    libpq-dev \
    zlib1g-dev libicu-dev g++ \
    libzip-dev \
    libfreetype6-dev \
    libssl-dev \
    redis-server \
    libtool \
    curl \
    wget

RUN apt-get update \
    && apt-get -y --no-install-recommends install bash-completion wget php8.3-curl php8.3-pgsql php8.3-redis php8.3-dom php8.3-xdebug php8.3-bcmath php8.3-gd php8.3-intl

COPY docker-php-entrypoint.sh /usr/local/bin/

RUN chmod +x /usr/local/bin/docker-php-entrypoint.sh

WORKDIR "/app"

EXPOSE $XDEBUG_PORT

RUN curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/local/bin --filename=composer

ENTRYPOINT ["docker-php-entrypoint.sh"]
CMD ["php-fpm8.3", "-F"]
