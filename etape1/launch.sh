#!/bin/bash
docker stop http script 2>/dev/null || true
docker rm http script 2>/dev/null || true
docker network create tp3-network 2>/dev/null || true
docker run -d --name script --network tp3-network -v /$(pwd)/src:/app php:8-fpm
docker run -d --name http --network tp3-network -p 8080:8080 -v /$(pwd)/src:/app -v /$(pwd)/config/default.conf:/etc/nginx/conf.d/default.conf nginx:alpine
