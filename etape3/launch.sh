#!/bin/bash
echo "Étape 3 : Docker Compose"
docker-compose down 2>/dev/null
docker-compose up -d
echo "Containers lancés. Vérifie : http://localhost:8080/"
