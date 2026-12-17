#!/bin/bash

# Stop the script if a command fails
set -e

# Get the project directory
PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# Move to the project directory
cd "$PROJECT_DIR"

# Define Docker image, container and port
IMAGE_NAME="projet-final"
CONTAINER_NAME="site"
PORT="8081"

# Check that Docker is available
if ! docker info >/dev/null 2>&1; then
    echo "Erreur: Docker n'est pas disponible."
    exit 1
fi

# Update the project from GitHub
echo "[1/4] Mise à jour du projet..."
git pull origin main

# Build the Docker image
echo "[2/4] Construction de l'image..."
docker build -t "$IMAGE_NAME" .

# Remove the old container if it exists
echo "[3/4] Suppression de l'ancien conteneur..."
docker rm -f "$CONTAINER_NAME" 2>/dev/null || true

# Start the new container
echo "[4/4] Démarrage du conteneur..."
docker run -d --name "$CONTAINER_NAME" -p "$PORT:80" --restart unless-stopped "$IMAGE_NAME"

# Wait for Apache and check that the website responds
echo "Vérification du site..."

SUCCESS=false

for i in {1..10}; do
    if curl -fsS "http://localhost:$PORT/" >/dev/null 2>&1; then
        SUCCESS=true
        break
    fi

    sleep 2
done

# Display deployment result
if [ "$SUCCESS" = true ]; then
    echo "Déploiement réussi !"
else
    echo "Erreur: Le site ne répond pas après 20 secondes."
    docker logs "$CONTAINER_NAME"
    exit 1
fi
