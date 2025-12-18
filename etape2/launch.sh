#!/bin/bash
docker stop http script data 2>/dev/null || true
docker rm http script data 2>/dev/null || true
docker network create tp3-network 2>/dev/null || true
docker build -t php-mysqli .
docker run -d --name data --network tp3-network -v $(pwd)/db:/docker-entrypoint-initdb.d -e MARIADB_RANDOM_ROOT_PASSWORD=yes mariadb:latest
docker run -d --name script --network tp3-network -v $(pwd)/src:/app php-mysqli
docker run -d --name http --network tp3-network -p 8080:8080 -v $(pwd)/src:/app -v $(pwd)/config/default.conf:/etc/nginx/conf.d/default.conf nginx:alpine
