#!/bin/sh
set -eu

. /run/secrets/wp_passwords
admin_password="$WP_ADMIN_PASSWORD"
user_password="$WP_USER_PASSWORD"