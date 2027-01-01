
FROM php:8.3-apache

RUN a2enmod rewrite headers \
    && sed -i 's/^Listen 80$/Listen 8080/' /etc/apache2/ports.conf \
    && sed -i 's/<VirtualHost \*:80>/<VirtualHost *:8080>/' /etc/apache2/sites-available/000-default.conf \
    && printf '<Directory /var/www/html>\n    AllowOverride All\n    Require all granted\n    Options -Indexes\n</Directory>\n' > /etc/apache2/conf-available/privatebin.conf \
    && a2enconf privatebin

WORKDIR /var/www/html

COPY . .

RUN mkdir -p data \
    && chown -R www-data:www-data data \
    && chmod 750 data

EXPOSE 8080

CMD ["apache2-foreground"]
