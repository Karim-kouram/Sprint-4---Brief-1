
-- ==========================================
-- FLORADESK - SQL QUERIES
-- MySQL 8.4
-- ==========================================

USE floradesk;


-- ==========================================
-- 1. Liste des plantes avec leur catégorie
-- Triées par nom
-- ==========================================

SELECT
    p.id,
    p.nom AS plante,
    p.prix_vente,
    p.stock,
    c.nom AS categorie
FROM plantes p
INNER JOIN categories c ON p.categorie_id = c.id
ORDER BY p.nom ASC;


-- ==========================================
-- 2. Plantes en stock critique
-- Stock <= seuil d'alerte
-- ==========================================

SELECT
    id,
    nom,
    stock,
    seuil_alerte
FROM plantes
WHERE stock <= seuil_alerte
ORDER BY stock ASC;


-- ==========================================
-- 3. Nombre de plantes par catégorie
-- Inclure les catégories vides
-- ==========================================

SELECT
    c.id,
    c.nom AS categorie,
    COUNT(p.id) AS nombre_plantes
FROM categories c
LEFT JOIN plantes p ON c.id = p.categorie_id
GROUP BY c.id, c.nom
ORDER BY c.nom;


-- ==========================================
-- 4. Valeur du stock par catégorie
-- Prix de vente x stock
-- Inclure les catégories vides
-- ==========================================

SELECT
    c.nom AS categorie,
    COALESCE(SUM(p.prix_vente * p.stock), 0) AS valeur_stock
FROM categories c
LEFT JOIN plantes p ON c.id = p.categorie_id
GROUP BY c.id, c.nom
ORDER BY valeur_stock DESC;


-- ==========================================
-- 5. Plantes jamais commandées
-- ==========================================

SELECT
    p.id,
    p.nom
FROM plantes p
WHERE NOT EXISTS (
    SELECT 1
    FROM commande_plante cp
    WHERE cp.plante_id = p.id
);


-- ==========================================
-- 6. Clients qui n'ont jamais commandé
-- ==========================================

SELECT
    cl.id,
    cl.nom,
    cl.email
FROM clients cl
WHERE NOT EXISTS (
    SELECT 1
    FROM commandes co
    WHERE co.client_id = cl.id
);


-- ==========================================
-- 7. Détail d'une commande
-- Plantes, quantités et sous-totaux
-- Modifier l'identifiant selon la commande
-- ==========================================

SET @commande_id = 1;

SELECT
    co.id AS commande_id,
    p.nom AS plante,
    cp.quantite,
    cp.prix_unitaire,
    (cp.quantite * cp.prix_unitaire) AS sous_total
FROM commandes co
INNER JOIN commande_plante cp
    ON co.id = cp.commande_id
INNER JOIN plantes p
    ON cp.plante_id = p.id
WHERE co.id = @commande_id;


-- ==========================================
-- 8. Total de chaque commande
-- ==========================================

SELECT
    co.id AS commande_id,
    co.date_commande,
    co.statut,
    COALESCE(
        SUM(cp.quantite * cp.prix_unitaire), 0
    ) AS total_commande
FROM commandes co
LEFT JOIN commande_plante cp
    ON co.id = cp.commande_id
GROUP BY co.id, co.date_commande, co.statut
ORDER BY co.id;


-- ==========================================
-- 9. Chiffre d'affaires par ville
-- Commandes livrées seulement
-- ==========================================

SELECT
    cl.ville,
    SUM(cp.quantite * cp.prix_unitaire) AS chiffre_affaires
FROM clients cl
INNER JOIN commandes co
    ON cl.id = co.client_id
INNER JOIN commande_plante cp
    ON co.id = cp.commande_id
WHERE co.statut = 'livrée'
GROUP BY cl.ville
ORDER BY chiffre_affaires DESC;


-- ==========================================
-- 10. Les 3 plantes les plus vendues
-- En quantité
-- Commandes livrées seulement
-- ==========================================

SELECT
    p.id,
    p.nom,
    SUM(cp.quantite) AS quantite_vendue
FROM plantes p
INNER JOIN commande_plante cp
    ON p.id = cp.plante_id
INNER JOIN commandes co
    ON cp.commande_id = co.id
WHERE co.statut = 'livrée'
GROUP BY p.id, p.nom
ORDER BY quantite_vendue DESC
LIMIT 3;


-- ==========================================
-- 11. Fournisseur le moins cher pour chaque plante
-- Affiche aussi les égalités de prix
-- ==========================================

SELECT
    p.nom AS plante,
    f.nom AS fournisseur,
    pf.prix_achat
FROM plante_fournisseur pf
INNER JOIN plantes p
    ON pf.plante_id = p.id
INNER JOIN fournisseurs f
    ON pf.fournisseur_id = f.id
WHERE pf.prix_achat = (
    SELECT MIN(pf2.prix_achat)
    FROM plante_fournisseur pf2
    WHERE pf2.plante_id = pf.plante_id
)
ORDER BY p.nom;


-- ==========================================
-- 12. Marge de chaque plante
-- Prix vente - prix achat minimum
-- ==========================================

SELECT
    p.id,
    p.nom,
    p.prix_vente,
    MIN(pf.prix_achat) AS prix_achat_min,
    (p.prix_vente - MIN(pf.prix_achat)) AS marge
FROM plantes p
LEFT JOIN plante_fournisseur pf
    ON p.id = pf.plante_id
GROUP BY p.id, p.nom, p.prix_vente
ORDER BY marge DESC;


-- ==========================================
-- 13. Client qui a dépensé le plus
-- Commandes livrées seulement
-- ==========================================

SELECT
    cl.id,
    cl.nom,
    cl.ville,
    SUM(cp.quantite * cp.prix_unitaire) AS total_depense
FROM clients cl
INNER JOIN commandes co
    ON cl.id = co.client_id
INNER JOIN commande_plante cp
    ON co.id = cp.commande_id
WHERE co.statut = 'livrée'
GROUP BY cl.id, cl.nom, cl.ville
ORDER BY total_depense DESC
LIMIT 1;


-- ==========================================
-- 14. Vue des plantes en stock critique
-- ==========================================

CREATE OR REPLACE VIEW v_stock_critique AS
SELECT
    p.id,
    p.nom,
    p.stock,
    p.seuil_alerte,
    c.nom AS categorie
FROM plantes p
INNER JOIN categories c
    ON p.categorie_id = c.id
WHERE p.stock <= p.seuil_alerte;


-- Consulter la vue
SELECT * FROM v_stock_critique;


-- ==========================================
-- 15. INSERT, UPDATE et DELETE
-- Exemple sur une plante de test
-- ==========================================

-- INSERT
INSERT INTO plantes (
    nom,
    prix_vente,
    stock,
    seuil_alerte,
    categorie_id
)
VALUES (
    'Plante Test',
    50.00,
    10,
    3,
    1
);

-- Récupérer l'identifiant de la plante insérée
SET @plante_test_id = LAST_INSERT_ID();


-- UPDATE
UPDATE plantes
SET
    prix_vente = 60.00,
    stock = 15
WHERE id = @plante_test_id;


-- DELETE
DELETE FROM plantes
WHERE id = @plante_test_id;


-- ==========================================
-- END OF QUERIES
-- ==========================================
