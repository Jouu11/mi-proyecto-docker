#!/bin/bash

echo "Iniciando despliegue..."
echo "Fecha: $(date)"

ARCHIVO="backup_$(date +%Y-%m-%d_%H-%M-%S).tar.gz"

echo "Generando paquete: $ARCHIVO"

tar -czf $ARCHIVO app.py requirements.txt Dockerfile buildspec.yml docker-compose.yml deploy.sh

echo "Paquete generado correctamente: $ARCHIVO"
ls -lh $ARCHIVO