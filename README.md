# Projet Final - Linux & Docker

## 1. Présentation du projet

Ce projet consiste à déployer un site web avec Docker et Apache.
Il utilise GitHub pour la gestion du code source et Linux pour
l'automatisation du déploiement et le suivi des statistiques.

## 2. Technologies utilisées

- Linux (Ubuntu / WSL)
- Docker
- PHP 8.4
- Apache
- Git et GitHub
- Bash

## 3. Structure du projet

```text
projet-final/
├── site/
├── scripts/
│   ├── deploy.sh
│   └── stats.sh
├── Dockerfile
├── .dockerignore
└── README.md
```

## 4. Installation sur un nouveau serveur

### Cloner le projet

```bash
git clone https://github.com/Les-Barkoninjas/projet-final.git
cd projet-final
```

### Configurer le domaine local

Ajouter dans `/etc/hosts` :

```text
127.0.0.1 barkoninjas.test
```

### Premier déploiement

```bash
chmod +x scripts/*.sh
./scripts/deploy.sh
```

Le site sera accessible à :

http://barkoninjas.test:8081

## 5. Scripts

### deploy.sh

- Récupère les dernières modifications depuis GitHub.
- Construit l'image Docker.
- Remplace l'ancien conteneur.
- Démarre le nouveau conteneur sur le port 8081.
- Vérifie que le site répond.

### stats.sh

Affiche :
- Le nombre total de requêtes.
- Le nombre d'erreurs 404.
- L'adresse IP la plus active.
- La page la plus demandée.

Utilisation :

```bash
./scripts/stats.sh
```

## 6. Docker

Image utilisée : `projet-final`

Conteneur utilisé : `site`

Port : `8081`

## 7. Répartition des tâches

- Imane : Dockerfile et configuration Docker.
- Hafsa : scripts deploy.sh et stats.sh.
- Marie : site web, GitHub et intégration.

## 8. Captures d'écran

Ajouter ici les captures d'écran suivantes :

1. Réussite du déploiement avec `./scripts/deploy.sh`.
2. Résultat des statistiques avec `./scripts/stats.sh`.
3. Test du site avec `curl http://barkoninjas.test:8081`.
