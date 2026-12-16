
# 🌱 FloraDesk – Base de données

## 1. Présentation du projet

FloraDesk est une application de gestion de pépinière permettant de gérer les plantes, les catégories, les fournisseurs, les clients et les commandes.

La base de données est conçue avec MySQL 8.4 et permet d'assurer la cohérence des données grâce aux clés primaires, clés étrangères et contraintes d'intégrité.

## 2. Technologies utilisées

- MySQL 8.4
- Docker
- Docker Compose
- phpMyAdmin 5.2
- dbdiagram.io (modélisation ERD)

## 3. Modèle des tables

La base de données FloraDesk contient 7 tables :

### 3.1 Table `categories`

Stocke les différentes catégories de plantes.

| Attribut | Type | Clé / Contrainte |
|---|---|---|
| id | INT | PK, AUTO_INCREMENT |
| nom | VARCHAR(100) | UNIQUE, NOT NULL |

### 3.2 Table `plantes`

Stocke les informations relatives aux plantes.

| Attribut | Type | Clé / Contrainte |
|---|---|---|
| id | INT | PK, AUTO_INCREMENT |
| nom | VARCHAR(100) | NOT NULL |
| prix_vente | DECIMAL(10,2) | NOT NULL, CHECK > 0 |
| stock | INT | NOT NULL, DEFAULT 0, CHECK >= 0 |
| seuil_alerte | INT | NOT NULL, DEFAULT 5 |
| categorie_id | INT | FK → categories.id |

### 3.3 Table `fournisseurs`

Stocke les informations des fournisseurs.

| Attribut | Type | Clé / Contrainte |
|---|---|---|
| id | INT | PK, AUTO_INCREMENT |
| nom | VARCHAR(100) | NOT NULL |
| ville | VARCHAR(100) | NOT NULL |
| telephone | VARCHAR(20) | NOT NULL |

### 3.4 Table `plante_fournisseur`

Table de liaison entre les plantes et les fournisseurs (relation N:N).

| Attribut | Type | Clé / Contrainte |
|---|---|---|
| plante_id | INT | PK, FK → plantes.id |
| fournisseur_id | INT | PK, FK → fournisseurs.id |
| prix_achat | DECIMAL(10,2) | NOT NULL, CHECK > 0 |

La clé primaire est composée de `plante_id` et `fournisseur_id`.

### 3.5 Table `clients`

Stocke les informations des clients.

| Attribut | Type | Clé / Contrainte |
|---|---|---|
| id | INT | PK, AUTO_INCREMENT |
| nom | VARCHAR(100) | NOT NULL |
| ville | VARCHAR(100) | NOT NULL |
| telephone | VARCHAR(20) | NOT NULL |
| email | VARCHAR(150) | UNIQUE, NOT NULL |

### 3.6 Table `commandes`

Stocke les commandes passées par les clients.

| Attribut | Type | Clé / Contrainte |
|---|---|---|
| id | INT | PK, AUTO_INCREMENT |
| date_commande | DATE | NOT NULL |
| statut | ENUM | en attente, livrée, annulée |
| client_id | INT | FK → clients.id |

### 3.7 Table `commande_plante`

Table de liaison entre les commandes et les plantes (relation N:N).

| Attribut | Type | Clé / Contrainte |
|---|---|---|
| commande_id | INT | PK, FK → commandes.id |
| plante_id | INT | PK, FK → plantes.id |
| quantite | INT | NOT NULL, CHECK >= 1 |
| prix_unitaire | DECIMAL(10,2) | NOT NULL, CHECK > 0 |

La clé primaire est composée de `commande_id` et `plante_id`.

Le prix unitaire conserve le prix de la plante au moment de la commande.

## 4. Relations entre les tables

| Relation | Cardinalité | Description |
|---|---|---|
| categories → plantes | 1:N | Une catégorie contient plusieurs plantes. |
| plantes ↔ fournisseurs | N:N | Une plante peut avoir plusieurs fournisseurs. |
| clients → commandes | 1:N | Un client peut passer plusieurs commandes. |
| commandes ↔ plantes | N:N | Une commande contient plusieurs plantes. |

## 5. Contraintes d'intégrité

Les contraintes suivantes assurent la cohérence des données :

- PRIMARY KEY : identifie chaque enregistrement.
- FOREIGN KEY : garantit l'intégrité référentielle.
- NOT NULL : interdit les valeurs NULL.
- UNIQUE : empêche les doublons.
- CHECK : vérifie les règles métier.
- DEFAULT : définit une valeur par défaut.
- ON DELETE RESTRICT : empêche la suppression d'une catégorie contenant des plantes.
- ON DELETE CASCADE : supprime les associations dépendantes lors de la suppression d'une plante ou d'un fournisseur.

## 6. Modélisation ERD

Le diagramme ERD représente les entités, leurs attributs, les clés primaires, les clés étrangères et les cardinalités.

Le modèle a été réalisé avec dbdiagram.io et doit être mis à jour après la correction en binôme.

![FloraDesk ERD](docs/erd.png)

## 7. Organisation des fichiers SQL

```text
floradesk-db/
│
├── docker-compose.yml
├── schema.sql
├── data.sql
└── README.md
```

- `schema.sql` : création de la base de données et des tables.
- `data.sql` : insertion des données de test.
- `docker-compose.yml` : configuration des conteneurs MySQL et phpMyAdmin.
- `README.md` : documentation du projet.

## 8. Données de test

La base contient les données initiales suivantes :

| Table | Nombre d'enregistrements |
|---|---:|
| categories | 5 |
| plantes | 15 |
| fournisseurs | 4 |
| clients | 8 |
| commandes | 10 |

## 9. Auteur

Projet réalisé dans le cadre du Sprint 4 – FloraDesk.
