
-- ==========================================
-- FLORADESK - DATA SEED
-- MySQL 8.4
-- ==========================================

USE floradesk;

-- ==========================================
-- 1. CATEGORIES (5)
-- ==========================================

INSERT INTO categories (id, nom) VALUES
(1, 'Ornementale'),
(2, 'Aromatique'),
(3, 'Fruitier'),
(4, 'Grasse'),
(5, 'Potagère');


-- ==========================================
-- 2. PLANTES (15)
-- ==========================================

INSERT INTO plantes
(id, nom, prix_vente, stock, seuil_alerte, categorie_id)
VALUES
(1, 'Monstera Deliciosa', 180.00, 12, 5, 1),
(2, 'Ficus Elastica', 120.00, 8, 3, 1),
(3, 'Lavande', 45.00, 20, 5, 2),
(4, 'Menthe', 25.00, 3, 5, 2),
(5, 'Basilic', 30.00, 15, 5, 2),
(6, 'Citronnier', 250.00, 7, 3, 3),
(7, 'Oranger', 280.00, 5, 3, 3),
(8, 'Olivier', 350.00, 4, 2, 3),
(9, 'Aloe Vera', 60.00, 18, 5, 4),
(10, 'Cactus', 40.00, 25, 8, 4),
(11, 'Echeveria', 55.00, 2, 5, 4),
(12, 'Tomate', 20.00, 30, 10, 5),
(13, 'Poivron', 22.00, 12, 5, 5),
(14, 'Persil', 18.00, 2, 5, 2),
(15, 'Rosier', 95.00, 9, 3, 1),
(16, 'Orchidée', 95.00, 9, 3, 1);

-- ==========================================
-- 3. FOURNISSEURS (4)
-- ==========================================

INSERT INTO fournisseurs (id, nom, ville, telephone) VALUES
(1, 'Green Garden', 'Casablanca', '0612345678'),
(2, 'Nature Plus', 'Rabat', '0623456789'),
(3, 'Flora Maroc', 'Safi', '0634567890'),
(4, 'Eco Plants', 'Marrakech', '0645678901');


-- ==========================================
-- 4. PLANTE_FOURNISSEUR
-- Relations N:N
-- ==========================================

INSERT INTO plante_fournisseur
(plante_id, fournisseur_id, prix_achat)
VALUES
(1, 1, 110.00),
(1, 2, 115.00),
(2, 1, 75.00),
(2, 3, 80.00),
(3, 2, 25.00),
(3, 4, 28.00),
(4, 2, 12.00),
(4, 3, 14.00),
(5, 1, 15.00),
(5, 4, 16.00),
(6, 3, 170.00),
(6, 4, 180.00),
(7, 1, 190.00),
(7, 3, 200.00),
(8, 2, 240.00),
(8, 4, 250.00),
(9, 1, 35.00),
(10, 2, 20.00),
(11, 3, 30.00),
(12, 4, 10.00),
(13, 1, 11.00),
(14, 2, 8.00),
(15, 3, 55.00);


-- ==========================================
-- 5. CLIENTS (8)
-- ==========================================

INSERT INTO clients
(id, nom, ville, telephone, email)
VALUES
(1, 'Ahmed Benali', 'Safi', '0611111111', 'ahmed@gmail.com'),
(2, 'Sara Amrani', 'Casablanca', '0622222222', 'sara@gmail.com'),
(3, 'Youssef Karim', 'Rabat', '0633333333', 'youssef@gmail.com'),
(4, 'Salma Idrissi', 'Marrakech', '0644444444', 'salma@gmail.com'),
(5, 'Omar Alaoui', 'Safi', '0655555555', 'omar@gmail.com'),
(6, 'Nadia Mansouri', 'Agadir', '0666666666', 'nadia@gmail.com'),
(7, 'Hicham Berrada', 'El Jadida', '0677777777', 'hicham@gmail.com'),
(8, 'Imane Tazi', 'Rabat', '0688888888', 'imane@gmail.com'),
(9, 'karim kouram', 'Safi', '0699999999', 'karim@gmail.com');
-- ==========================================
-- 6. COMMANDES (10)
-- ==========================================

INSERT INTO commandes
(id, date_commande, statut, client_id)
VALUES
(1, '2026-12-01', 'livrée', 1),
(2, '2026-12-02', 'en attente', 2),
(3, '2026-12-03', 'livrée', 3),
(4, '2026-12-04', 'annulée', 4),
(5, '2026-12-05', 'en attente', 5),
(6, '2026-12-06', 'livrée', 6),
(7, '2026-12-07', 'en attente', 7),
(8, '2026-12-08', 'livrée', 8),
(9, '2026-12-09', 'annulée', 1),
(10, '2026-12-10', 'en attente', 3);


-- ==========================================
-- 7. COMMANDE_PLANTE
-- Détails des commandes
-- ==========================================

INSERT INTO commande_plante
(commande_id, plante_id, quantite, prix_unitaire)
VALUES
(1, 1, 2, 180.00),
(1, 3, 3, 45.00),

(2, 2, 1, 120.00),
(2, 5, 4, 30.00),

(3, 6, 1, 250.00),
(3, 9, 2, 60.00),

(4, 4, 5, 25.00),
(4, 12, 10, 20.00),

(5, 8, 1, 350.00),
(5, 10, 3, 40.00),

(6, 7, 2, 280.00),
(6, 13, 5, 22.00),

(7, 11, 4, 55.00),
(7, 14, 3, 18.00),

(8, 15, 2, 95.00),
(8, 3, 2, 45.00),

(9, 1, 1, 180.00),
(9, 9, 3, 60.00),

(10, 5, 6, 30.00),
(10, 12, 8, 20.00),
(10, 2, 1, 120.00);


-- ==========================================
-- END OF DATA SEED
-- ==========================================
