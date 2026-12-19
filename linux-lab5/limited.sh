#!/bin/bash
set -eu
cd /wp
test -s mysql.env && test -s wp.env || exit 1
docker stop site db
docker rename site site-old
docker rename db db-old
docker network disconnect labnet db-old 2>/dev/null || true
docker run -d --name db --network labnet --restart unless-stopped \
  --cpus=0.30 --memory=512m --env-file mysql.env \
  -v /wp/db_data:/var/lib/mysql mysql:8.0
docker run -d --name site --network labnet --restart unless-stopped \
  --cpus=0.30 --memory=384m --env-file wp.env -p 8080:80 \
  -v /wp/wp_data:/var/www/html/wp-content \
  wordpress:6.8-php8.3-apache
