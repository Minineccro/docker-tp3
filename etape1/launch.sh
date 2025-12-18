#!/bin/bash
echo "?tape 1 : Lancement de Nginx + PHP-FPM"

# Arr?ter les containers existants
docker stop http script 2>/dev/null || true
docker rm http script 2>/dev/null || true

# Cr?er le r?seau si pas existant
docker network create tp3-network 2>/dev/null || true

# Lancer PHP-FPM
docker run -d \
  --name script \
  --network tp3-network \
  -v /$(pwd)/src:/app \
  php:8-fpm

# Lancer Nginx
docker run -d \
  --name http \
  --network tp3-network \
  -p 8080:8080 \
  -v /$(pwd)/src:/app \
  -v /$(pwd)/config/default.conf:/etc/nginx/conf.d/default.conf \
  nginx:alpine

echo "Containers lanc?s. V?rifie : http://localhost:8080/"
