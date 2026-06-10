FROM php:8.4.22-apache-trixie

# Be explicit about what the working dir is.
WORKDIR /var/www/html

# Create the non root apache user.
RUN groupadd -r apache && \
    useradd -r -g apache apache

# Fix permissions for the apache user so it can write logs etc.
RUN mkdir -p /var/run/apache2 /var/lock/apache2 /var/log/apache2
RUN chown -R apache:apache /var/run/apache2 /var/lock/apache2 /var/log/apache2 /var/www/html

# Copy the app content to the apache html folder.
COPY ./app /var/www/html

# Start Apache as the apache user-
USER apache
CMD ["/usr/sbin/apache2ctl", "-D", "FOREGROUND"]
