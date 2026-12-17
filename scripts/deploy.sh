#!/bin/bash

# =====================================
# Deployment Script
# Linux Project
# =====================================

set -e

# Configuration
PROJECT_NAME="linux-project"
CONTAINER_NAME="linux-project"
PORT="8081"
IMAGE_NAME="linux-project"

echo "=================================="
echo "       DEPLOYMENT STARTED"
echo "=================================="

# Check required commands
for cmd in docker git curl; do
    if ! command -v "$cmd" >/dev/null 2>&1; then
        echo "Erreur: $cmd n'est pas installé."
        exit 1
    fi
done

# Check Docker
if ! docker info >/dev/null 2>&1; then
    echo "Erreur: Docker n'est pas disponible."
    exit 1
fi

# Go to project directory
PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$PROJECT_DIR"

echo "[1/5] Mise à jour du projet..."

if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    git pull origin main
else
    echo "Attention: dépôt Git non détecté."
fi

# Build Docker image
echo "[2/5] Construction de l'image Docker..."

docker build -t "$IMAGE_NAME" .

# Remove old container
echo "[3/5] Suppression de l'ancien conteneur..."

docker rm -f "$CONTAINER_NAME" 2>/dev/null || true

# Start new container
echo "[4/5] Démarrage du conteneur..."

docker run -d \
    --name "$CONTAINER_NAME" \
    -p "$PORT:80" \
    --restart unless-stopped \
    "$IMAGE_NAME"

# Test website
echo "[5/5] Vérification du site..."

SUCCESS=false

for i in {1..10}; do
    if curl -fsS "http://127.0.0.1:$PORT/" >/dev/null; then
        SUCCESS=true
        break
    fi
    sleep 2
done

if [ "$SUCCESS" = true ]; then
    echo "=================================="
    echo "       DEPLOIEMENT REUSSI"
    echo "=================================="
    echo "Site: http://localhost:$PORT"
else
    echo "Erreur: Le site ne répond pas."
    docker logs "$CONTAINER_NAME"
    exit 1
fi