#!/bin/bash

# =====================================
# Docker Statistics Script
# Linux Project
# =====================================

set -e

CONTAINER_NAME="projet-final"

echo "=================================="
echo "       STATISTIQUES DOCKER"
echo "=================================="

# Check Docker installation
if ! command -v docker >/dev/null 2>&1; then
    echo "Erreur: Docker n'est pas installé."
    exit 1
fi

# Check container existence
if ! docker inspect "$CONTAINER_NAME" >/dev/null 2>&1; then
    echo "Erreur: Conteneur introuvable."
    exit 1
fi

# Check container status
STATUS=$(docker inspect \
    --format='{{.State.Status}}' "$CONTAINER_NAME")

echo ""
echo "Nom du conteneur : $CONTAINER_NAME"
echo "Statut            : $STATUS"

if [ "$STATUS" != "running" ]; then
    echo "Le conteneur n'est pas en cours d'exécution."
    exit 1
fi

echo ""
echo "----------------------------------"
echo "       RESSOURCES UTILISEES"
echo "----------------------------------"

docker stats --no-stream \
    --format "CPU: {{.CPUPerc}}
Memoire: {{.MemUsage}}
Memoire %: {{.MemPerc}}
Reseau: {{.NetIO}}
Disque: {{.BlockIO}}
Processus: {{.PIDs}}" \
    "$CONTAINER_NAME"

echo ""
echo "=================================="
echo "       FIN DES STATISTIQUES"
echo "=================================="
