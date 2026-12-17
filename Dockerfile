# Use PHP with Apache
FROM php:8.4-apache

# Set working directory
WORKDIR /var/www/html

# Copy website files
COPY site/ /var/www/html/

# Enable Apache rewrite module
RUN a2enmod rewrite

# Set permissions
RUN chown -R www-data:www-data /var/www/html \
    && chmod -R 755 /var/www/html

# Expose Apache port
EXPOSE 80

# Start Apache server
CMD ["apache2-foreground"]
