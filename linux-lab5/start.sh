#!/bin/bash
set -eu
umask 077
mkdir -p /wp/{db_data,wp_data}
cd /wp
[[ ! -f mysql.env && ! -f wp.env ]] || exit 1
dbpass=$(openssl rand -hex 20)
rootpass=$(openssl rand -hex 20)
cat > mysql.env <<VARS
MYSQL_ROOT_PASSWORD=$rootpass
MYSQL_DATABASE=blog
MYSQL_USER=writer
MYSQL_PASSWORD=$dbpass
VARS
cat > wp.env <<VARS
WORDPRESS_DB_HOST=db
WORDPRESS_DB_NAME=blog
WORDPRESS_DB_USER=writer
WORDPRESS_DB_PASSWORD=$dbpass
VARS
docker network create labnet
docker run -d --name db --network labnet \
  -v /wp/db_data:/var/lib/mysql \
  -e MYSQL_ROOT_PASSWORD="$rootpass" -e MYSQL_DATABASE=blog \
  -e MYSQL_USER=writer -e MYSQL_PASSWORD="$dbpass" mysql:8.0
docker run -d --name site --network labnet -p 8080:80 \
  -v /wp/wp_data:/var/www/html/wp-content \
  -e WORDPRESS_DB_HOST=db -e WORDPRESS_DB_NAME=blog \
  -e WORDPRESS_DB_USER=writer -e WORDPRESS_DB_PASSWORD="$dbpass" \
  wordpress:6.8-php8.3-apache
