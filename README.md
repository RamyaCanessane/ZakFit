# ZakFit

**ZakFit** est une application mobile iOS de suivi nutritionnel et d'activités physiques, accompagnée d'une API REST développée en Swift avec Vapor et d'une base de données MariaDB.

---

## Structure du dépôt

Le dépôt est organisé autour des différents livrables du projet :

```text
zakfit/
├── backend/              # Projet API REST en Swift (Vapor)
├── front/                # Application mobile iOS en SwiftUI
├── database/             # Scripts SQL de création des tables et jeux de données
│   ├── create_tables.sql # Création du schéma de la base de données (à exécuter en premier)
│   └── mocks.sql         # Insertion des données de test (à exécuter après) create_tables.sql)
├── docs/                 # Documentation et livrables de conception
│   ├── api/              # Documentation / ressources liées à l'API
│   ├── figma/            # Lien vers la maquette interactive Figma
│   ├── merise/           # Dictionnaire de données (périmètre cœur sans features optionnelles), MCD, MLD et MPD
│   └── uml/              # Diagrammes UML (cas d'utilisation et diagramme de classes)
└── README.md
```

### **Installation et lancement**

#### 1. Base de données (MariaDB)

Avant de lancer le serveur backend, initialiser la base de données MariaDB dans cet ordre précis :

Crée une base de données dédiée (ex. zakfit) dans son instance MariaDB.

Copier et exécuter d'abord le contenu du fichier database/create_tables.sql pour créer l'ensemble des tables et contraintes.

Copier et exécuter ensuite le contenu du fichier database/mocks.sql pour insérer les données de test.

Important : Il faut impérativement exécuter create_tables.sql avant mocks.sql, sans quoi l'insertion des données échouera.

#### 2. Backend (Vapor)

Ouvrir le projet situé dans le dossier backend/ avec Xcode (ou se placer dans backend/ en ligne de commande).

Vérifier la configuration de connexion à MariaDB (hôte, port, utilisateur, mot de passe, nom de la base).

Lancer le schéma ZakFitAPI (le serveur démarre sur http://127.0.0.1:8080).

Accéder à la documentation Swagger :

Une fois le serveur backend démarré, copier et coller le lien suivant dans son navigateur pour tester les routes de l'API :
http://127.0.0.1:8080/swagger/index.html

#### 3. Frontend (SwiftUI)

S'assurer que le serveur ZakFitAPI tourne bien sur http://127.0.0.1:8080.

Ouvrir le projet Xcode situé dans le dossier front/.

Sélectionner un simulateur iOS et lancer l'application (⌘R).
