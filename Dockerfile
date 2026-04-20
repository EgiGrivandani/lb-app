FROM php:8.1-fpm-alpine

RUN apk add --no-cache fcgi curl unzip

RUN curl -sSL https://github.com/bcit-ci/CodeIgniter/archive/refs/tags/3.1.13.zip -o ci3.zip && \
    unzip -q ci3.zip && \
    mv CodeIgniter-3.1.13 /ci3_base && \
    rm ci3.zip

WORKDIR /var/www/html

RUN echo '#!/bin/sh' > /usr/local/bin/entrypoint.sh && \
    echo 'if [ ! -d /var/www/html/system ]; then cp -r /ci3_base/system /var/www/html/; fi' >> /usr/local/bin/entrypoint.sh && \
    echo 'if [ ! -f /var/www/html/index.php ]; then cp /ci3_base/index.php /var/www/html/; fi' >> /usr/local/bin/entrypoint.sh && \
    echo 'if [ ! -d /var/www/html/application ]; then mkdir -p /var/www/html/application; fi' >> /usr/local/bin/entrypoint.sh && \
    echo 'cd /ci3_base/application && find . -type f -exec sh -c '\''test -f "/var/www/html/application/$1" || { mkdir -p "/var/www/html/application/$(dirname "$1")" 2>/dev/null; cp "$1" "/var/www/html/application/$1"; }'\'' _ {} \;' >> /usr/local/bin/entrypoint.sh && \
    echo 'exec "$@"' >> /usr/local/bin/entrypoint.sh && \
    chmod +x /usr/local/bin/entrypoint.sh

ENTRYPOINT ["entrypoint.sh"]
CMD ["php-fpm"]
