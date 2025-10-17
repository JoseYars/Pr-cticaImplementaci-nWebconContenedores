# Usamos la imagen oficial de PHP 8.2 con Apache
FROM php:8.2-apache

# Instalamos las extensiones PDO y PDO_MySQL que tu 'db.php' necesita
RUN docker-php-ext-install pdo pdo_mysql && docker-php-ext-enable pdo_mysql