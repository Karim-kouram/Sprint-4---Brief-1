
-- ==========================================
-- FLORADESK - DATABASE SCHEMA
-- MySQL 8.4
-- ==========================================

CREATE DATABASE IF NOT EXISTS floradesk
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE floradesk;

-- ==========================================
-- 1. TABLE CATEGORIES
-- ==========================================

CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL UNIQUE
);

-- ==========================================
-- 2. TABLE PLANTES
-- ==========================================

CREATE TABLE plantes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prix_vente DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    seuil_alerte INT NOT NULL DEFAULT 5,
    categorie_id INT NOT NULL,

    CONSTRAINT chk_prix_vente
        CHECK (prix_vente > 0),

    CONSTRAINT chk_stock
        CHECK (stock >= 0),

    CONSTRAINT chk_seuil_alerte
        CHECK (seuil_alerte >= 0),

    CONSTRAINT fk_plantes_categories
        FOREIGN KEY (categorie_id)
        REFERENCES categories(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- ==========================================
-- 3. TABLE FOURNISSEURS
-- ==========================================

CREATE TABLE fournisseurs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    ville VARCHAR(100) NOT NULL,
    telephone VARCHAR(20) NOT NULL
);

-- ==========================================
-- 4. TABLE PLANTE_FOURNISSEUR
-- Relation N:N
-- ==========================================

CREATE TABLE plante_fournisseur (
    plante_id INT NOT NULL,
    fournisseur_id INT NOT NULL,
    prix_achat DECIMAL(10,2) NOT NULL,

    PRIMARY KEY (plante_id, fournisseur_id),

    CONSTRAINT chk_prix_achat
        CHECK (prix_achat > 0),

    CONSTRAINT fk_pf_plante
        FOREIGN KEY (plante_id)
        REFERENCES plantes(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_pf_fournisseur
        FOREIGN KEY (fournisseur_id)
        REFERENCES fournisseurs(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- ==========================================
-- 5. TABLE CLIENTS
-- ==========================================

CREATE TABLE clients (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    ville VARCHAR(100) NOT NULL,
    telephone VARCHAR(20) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE
);

-- ==========================================
-- 6. TABLE COMMANDES
-- ==========================================

CREATE TABLE commandes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    date_commande DATE NOT NULL,
    statut ENUM('en attente', 'livrée', 'annulée')
        NOT NULL DEFAULT 'en attente',
    client_id INT NOT NULL,

    CONSTRAINT fk_commandes_clients
        FOREIGN KEY (client_id)
        REFERENCES clients(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- ==========================================
-- 7. TABLE COMMANDE_PLANTE
-- Relation N:N
-- ==========================================

CREATE TABLE commande_plante (
    commande_id INT NOT NULL,
    plante_id INT NOT NULL,
    quantite INT NOT NULL,
    prix_unitaire DECIMAL(10,2) NOT NULL,

    PRIMARY KEY (commande_id, plante_id),

    CONSTRAINT chk_quantite
        CHECK (quantite >= 1),

    CONSTRAINT chk_prix_unitaire
        CHECK (prix_unitaire > 0),

    CONSTRAINT fk_cp_commande
        FOREIGN KEY (commande_id)
        REFERENCES commandes(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_cp_plante
        FOREIGN KEY (plante_id)
        REFERENCES plantes(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);
