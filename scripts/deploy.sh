#!/usr/bin/env bash
# Script de déploiement Docker du projet.
#
# Prérequis :
# - Docker installé et daemon démarré
# - Un Dockerfile présent à la racine du dépôt
#
# Variables configurables (optionnelles) :
# - IMAGE_NAME     : nom de l'image Docker (défaut : projet-final-site)
# - CONTAINER_NAME : nom du conteneur Docker (défaut : projet-final-app)
# - HOST_PORT      : port exposé sur la machine hôte (défaut : 8080)
# - CONTAINER_PORT : port écouté dans le conteneur (défaut : 80)

set -euo pipefail

if ! command -v docker >/dev/null 2>&1; then
  echo "Erreur : Docker n'est pas installé ou introuvable dans le PATH." >&2
  exit 1
fi

if ! docker info >/dev/null 2>&1; then
  echo "Erreur : le daemon Docker ne répond pas. Lance Docker puis réessaie." >&2
  exit 1
fi

if [ ! -f "Dockerfile" ]; then
  echo "Erreur : aucun Dockerfile trouvé à la racine du projet." >&2
  exit 1
fi

IMAGE_NAME="${IMAGE_NAME:-projet-final-site}"
CONTAINER_NAME="${CONTAINER_NAME:-projet-final-app}"
HOST_PORT="${HOST_PORT:-8080}"
CONTAINER_PORT="${CONTAINER_PORT:-80}"

echo "1. Construction de l'image Docker (${IMAGE_NAME})..."
docker build -t "${IMAGE_NAME}" .

echo "2. Remplacement de l'ancien conteneur (${CONTAINER_NAME}) s'il existe..."
if docker ps -a --format '{{.Names}}' | grep -qx "${CONTAINER_NAME}"; then
  docker rm -f "${CONTAINER_NAME}"
fi

echo "3. Démarrage du nouveau conteneur sur le port ${HOST_PORT}..."
docker run -d \
  --name "${CONTAINER_NAME}" \
  -p "${HOST_PORT}:${CONTAINER_PORT}" \
  "${IMAGE_NAME}" >/dev/null

if ! docker ps --format '{{.Names}}' | grep -qx "${CONTAINER_NAME}"; then
  echo "Erreur : le conteneur ${CONTAINER_NAME} ne s'est pas lancé correctement." >&2
  exit 1
fi

echo "Déploiement terminé : http://localhost:${HOST_PORT}"
