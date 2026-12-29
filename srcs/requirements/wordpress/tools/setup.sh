#!/bin/sh
set -eu

wp_admin_password=$(cat /run/secrets/wp_root_password)
wp_user_password=$(cat /run/secrets/wp_password)
db_password=$(cat /run/secrets/db_password)

mkdir -p /var/www/html /run/php
cd /var/www/html

until mariadb -h "$MYSQL_HOST" -u "$MYSQL_USER" \
    -p"$db_password" "$MYSQL_DATABASE" -e "SELECT 1"; do
    echo "Waiting for MariaDB..."
    sleep 1
done

echo "MariaDB connection established"

if [ ! -f wp-load.php ]; then
    wp core download --allow-root
fi

if [ ! -f wp-config.php ]; then
    wp config create \
    --dbname="$MYSQL_DATABASE" \
    --dbuser="$MYSQL_USER" \
    --dbpass="$db_password" \
    --dbhost="$MYSQL_HOST:3306" \
    --allow-root
fi

if ! wp core is-installed --allow-root 2>/dev/null; then
    wp core install \
    --url="$WP_URL" \
    --title="$WP_TITLE" \
    --admin_user="$WP_ADMIN_USER" \
    --admin_password="$wp_admin_password" \
    --admin_email="$WP_ADMIN_EMAIL" \
    --skip-email \
    --allow-root
fi

if ! wp user get "$WP_USER" --allow-root >/dev/null 2>&1; then
    wp user create "$WP_USER" "$WP_USER_EMAIL" \
        --role=author \
        --user_pass="$wp_user_password" \
        --allow-root
fi

chown -R www-data:www-data /var/www/html

exec php-fpm8.2 -F