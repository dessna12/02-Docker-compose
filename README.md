# 🐳 TP Suivi de blagues - Setup Docker

Ce projet contient un **backend Node.js** avec une base de données **MySQL** et un **frontend simple**. L’objectif de ce README est de vous guider pour configurer et lancer le projet avec **Docker**.

---

## Prérequis

Avant de commencer, assurez-vous d’avoir :

- [Docker](https://docs.docker.com/get-docker/) installé
- [Docker Compose](https://docs.docker.com/compose/install/) installé
- Node.js et npm si vous voulez tester le backend en local (facultatif)

---

## 📄 Étape 1 : Préparer les fichiers Docker

Vous allez créer deux fichiers principaux :

1. **Dockerfile pour le backend**
   - Base : Node.js officielle (alpine)
   - Définir le Working directory to /usr/src/app
   - Copier le fichier package.json
   - Installer les dépendances
   - Copier les fichiers du backend
   - Exposer le port du serveur (ex: 3000)
   - Définir le point d’entrée (`CMD`)

2. **Dockerfile pour le frontend**
   - Base : Nginx ou une image légère de serveur HTTP
   - Copier l’`index.html` et les fichiers associés
   - Configurer le serveur pour servir la page

3. **docker-compose.yml**
   - Définir 3 services : `db`, `backend`, `frontend`
   - `db` : utiliser l’image MySQL officielle, définir les variables d’environnement (`MYSQL_ROOT_PASSWORD`, `MYSQL_DATABASE`, etc.)
   - `backend` : build depuis votre Dockerfile, définir les variables d'environnement (`DB_HOST`, `DB_USER`, `DB_PASSWORD`, `DB_NAME`, `DB_PORT`)
   - `frontend` : lier au port 8080
   - Configurer les réseaux pour que les conteneurs puissent communiquer

---

## 🧱 Étape 2 : Initialiser la base de données

- le fichier init.sql vous est fourni
- vous devez le monter en volume sur `:/docker-entrypoint-initdb.d/init.sql`qui executera automatiquement le sql à la création du conteneur


---

## ↔️ Étape 3 : Dépendances de containers 

- pensez à rajouter les dépendances de containers à l'aide de `depends_on` dans le service `backend` et `frontend`

---

## 🚀 Étape 4 : Lancer les conteneurs

- Construisez et démarrez vos conteneurs avec Docker Compose
- Vérifiez que :
  - Le backend répond sur `localhost:3000`
  - La base contient bien les blagues
  - Le frontend est accessible sur `localhost`

💡 Astuce pour vérifier que votre base de données s'est bien lancée vous pouvez faire 
```bash
docker exec -ti NOM_CONTAINER mysql -u root -p
```
Vous pouvez ensuite entrer le mot de passe et vérifier vos tables à l'aide de commandes SQL
```sql
SHOW DATABASES;
```



---

## 📊 Étape 5 : Test de l’application

- Ouvrez le frontend et essayez d’ajouter une nouvelle blague
- Vérifiez que la liste se met à jour correctement
- Vérifiez que le nombre total de blagues s’incrémente

---
