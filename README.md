# PHP2XML

Un petit outil Node.js qui extrait la configuration d'une application PHP uploadée, interroge la base de données détectée et génère des fichiers XML/XSL pour visualiser les tables.

## ✅ Points clés
- Serveur Node.js avec une interface d'upload ZIP d'une application PHP.
- Détection automatique de la configuration MySQL/PDO/Mysqli dans les fichiers PHP.
- Génération de fichiers XML et templates XSL pour visualiser les tables.

## Prérequis
- Node.js (>= 14)
- MySQL accessible depuis la machine où tourne le serveur

## Installation
1. Cloner le dépôt et se placer dans le dossier du projet :

```bash
cd PHP2XML
```

2. Installer les dépendances :

```bash
npm install
```

## Démarrage
Lancer le serveur :

```bash
npm start
# ou
node server.js
```

Le serveur écoute par défaut sur http://localhost:3000

## Utilisation
- Ouvrir l'interface principale dans le navigateur : `index.html` ou `http://localhost:3000`.
- Télécharger un fichier ZIP contenant une application PHP via le formulaire (endpoint `/upload`).
- Après traitement, les fichiers XML sont disponibles dans le dossier `data/` et sont visualisables via l'interface (`/data` ou `/view/:table`).
- Vous pouvez télécharger l'ensemble XML+XSL via `/download-app`.

## Structure du projet (extraits)
- `server.js` : serveur Express principal
- `package.json` : scripts et dépendances
- `data/` : fichiers XML générés
- `templates/` : XSLT générés pour visualisation
- `uploads/` : dossiers d'applications PHP uploadées

## Sécurité & limitations
- Ne pas exposer ce serveur en production sans vérifier la sécurité des uploads.
- Les heuristiques de détection DB ne sont pas infaillibles — vérifier les résultats avant utilisation.

## Licence
Choisir une licence pour ce projet (p.ex. MIT).

## Contact
Pour questions ou contributions, ouvrez une issue sur le dépôt GitHub.
