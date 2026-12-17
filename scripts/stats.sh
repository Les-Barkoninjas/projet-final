#!/bin/bash

# Get the container name, default is site
CONTAINER_NAME="${1:-site}"

# Check if the container exists
if ! docker container inspect "$CONTAINER_NAME" >/dev/null 2>&1; then
    echo "Erreur: Le conteneur $CONTAINER_NAME n'existe pas."
    exit 1
fi

# Read Apache logs from the container
LOGS=$(docker logs "$CONTAINER_NAME" 2>&1)

# Keep only Apache access log entries
ACCESS_LOGS=$(echo "$LOGS" | grep -E '^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+ ' || true)

# Check whether the container received requests
if [ -z "$ACCESS_LOGS" ]; then
    echo "Aucune visite enregistrée."
    exit 1
fi

# Display the total number of requests
echo "Nombre total de requêtes :"
echo "$ACCESS_LOGS" | wc -l

# Display the number of 404 errors
echo "Nombre d'erreurs 404 :"
echo "$ACCESS_LOGS" | grep -c '" 404 ' || true

# Display the most active IP address
echo "IP la plus active :"
echo "$ACCESS_LOGS" | cut -d' ' -f1 | sort | uniq -c | sort -rn | head -1

# Display the most requested page
echo "Page la plus demandée :"
echo "$ACCESS_LOGS" | cut -d' ' -f7 | sort | uniq -c | sort -rn | head -1
