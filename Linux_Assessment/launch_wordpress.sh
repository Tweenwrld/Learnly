#!/bin/bash

# Pull Docker images
docker pull wordpress
docker pull mysql

# Run MySQL container
docker run --name mysql-container \
  -e MYSQL_ROOT_PASSWORD=strongpassword \
  -e MYSQL_DATABASE=wordpress_db \
  -e MYSQL_USER=wp_user \
  -e MYSQL_PASSWORD=wp_pass \
  -d mysql:latest

# Run WordPress container
docker run --name wordpress-container \
  --link mysql-container:mysql \
  -e WORDPRESS_DB_HOST=mysql:3306 \
  -e WORDPRESS_DB_NAME=wordpress_db \
  -e WORDPRESS_DB_USER=wp_user \
  -e WORDPRESS_DB_PASSWORD=wp_pass \
  -p 80:80 \
  -d wordpress:latest

echo "WordPress and MySQL containers are running. Access WordPress via your EC2 public IP."
