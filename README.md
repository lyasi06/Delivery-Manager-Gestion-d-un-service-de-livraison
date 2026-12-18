# Delivery-Manager-Gestion-d-un-service-de-livraison

- Ce fichier présente les commandes SQL réalisées pour le projet
Delivery Manager -- Gestion d'un service de livraison.

Chaque commande est précédée d'un commentaire qui explique son rôle.

## github: [https://github.com/lyasi06];

## 1. Création de la base de données

```sql
-- Créer la base de données du projet.
CREATE DATABASE delivery_service;

-- Sélectionner la base de données à utiliser.
USE delivery_service;
```

## 2. Création des tables

### Table couriers

```sql
-- Créer la table qui contient les informations des livreurs.
CREATE TABLE couriers (
    -- Identifiant unique généré automatiquement.
    id INT AUTO_INCREMENT PRIMARY KEY,

    -- Nom du livreur, obligatoire et unique.
    name VARCHAR(100) UNIQUE NOT NULL,

    -- Numéro de téléphone obligatoire.
    phone VARCHAR(20) NOT NULL,

    -- Type de véhicule : motorcycle ou car.
    vehicle_type ENUM('motorcycle', 'car') NOT NULL,

    -- Description facultative du livreur.
    description TEXT
);
```

### Table deliveries

```sql
-- Créer la table qui contient les informations des livraisons.
CREATE TABLE deliveries (
    -- Identifiant unique généré automatiquement.
    id INT AUTO_INCREMENT PRIMARY KEY,

    -- Référence de la commande.
    order_reference VARCHAR(50) NOT NULL,

    -- Description de la livraison.
    description TEXT NOT NULL,

    -- Montant de la livraison, obligatoirement supérieur à zéro.
    amount DECIMAL(10,2) NOT NULL CHECK (amount > 0),

    -- Statut de la livraison : pending ou delivered.
    status ENUM('pending', 'delivered') NOT NULL,

    -- Date de la livraison.
    delivery_date DATE NOT NULL,

    -- Identifiant du livreur associé à la livraison.
    courier_id INT NOT NULL,

    -- Créer la relation entre deliveries et couriers.
    FOREIGN KEY (courier_id) REFERENCES couriers(id)
);
```

## 3. Vérification des tables

```sql
-- Afficher tous les livreurs.
SELECT * FROM couriers;

-- Afficher toutes les livraisons.
SELECT * FROM deliveries;

-- Afficher la structure de la table deliveries.
DESCRIBE deliveries;
```

## 4. Insertion des livreurs

```sql
-- Ajouter les six livreurs dans la table couriers.
INSERT INTO couriers (name, phone, vehicle_type, description)
VALUES
("zakaria", "0669977728", "motorcycle", "Experienced courier"),
("nidal", "0772905261", "car", "fast delivery"),
("jawad", "0644751343", "car", "city delivery"),
("mohemed", "0688725681", "motorcycle", "Reliable courier"),
("Omar", "0645678901", "car", "Professional courier"),
("Salma", "0667890123", "car", "Delivery specialist");
```

## 5. Insertion des livraisons

```sql
-- Ajouter les trente livraisons avec leurs informations
-- et les identifiants des livreurs correspondants.
INSERT INTO deliveries
(order_reference, description, amount, status, delivery_date, courier_id)
VALUES
('CMD001', 'Food delivery', 120.00, 'delivered', '2026-01-05', 1),
('CMD002', 'Clothes delivery', 250.00, 'pending', '2026-01-08', 2),
('CMD003', 'Electronics delivery', 750.00, 'delivered', '2026-01-12', 3),
('CMD004', 'Book delivery', 80.00, 'delivered', '2026-02-03', 4),
('CMD005', 'Furniture delivery', 1200.00, 'pending', '2026-02-07', 5),
('CMD006', 'Food delivery', 150.00, 'delivered', '2026-02-15', 6),
('CMD007', 'Phone delivery', 950.00, 'delivered', '2026-03-02', 1),
('CMD008', 'Shoes delivery', 300.00, 'pending', '2026-03-06', 2),
('CMD009', 'Laptop delivery', 1800.00, 'delivered', '2026-03-10', 3),
('CMD010', 'Document delivery', 50.00, 'delivered', '2026-03-18', 4),
('CMD011', 'Grocery delivery', 200.00, 'pending', '2026-04-04', 5),
('CMD012', 'Watch delivery', 600.00, 'delivered', '2026-04-09', 6),
('CMD013', 'TV delivery', 2200.00, 'delivered', '2026-04-15', 1),
('CMD014', 'Medicine delivery', 90.00, 'pending', '2026-04-21', 2),
('CMD015', 'Computer delivery', 1400.00, 'delivered', '2026-05-02', 3),
('CMD016', 'Pizza delivery', 100.00, 'delivered', '2026-05-08', 4),
('CMD017', 'Table delivery', 850.00, 'pending', '2026-05-14', 5),
('CMD018', 'Bag delivery', 180.00, 'delivered', '2026-05-20', 6),
('CMD019', 'Printer delivery', 700.00, 'delivered', '2026-06-03', 1),
('CMD020', 'Flower delivery', 60.00, 'pending', '2026-06-11', 2),
('CMD021', 'Monitor delivery', 1100.00, 'delivered', '2026-06-17', 3),
('CMD022', 'Toy delivery', 130.00, 'delivered', '2026-07-01', 4),
('CMD023', 'Sofa delivery', 2500.00, 'pending', '2026-07-07', 5),
('CMD024', 'Cake delivery', 170.00, 'delivered', '2026-07-13', 6),
('CMD025', 'Keyboard delivery', 220.00, 'delivered', '2026-08-02', 1),
('CMD026', 'Bicycle delivery', 900.00, 'pending', '2026-08-09', 2),
('CMD027', 'Camera delivery', 1600.00, 'delivered', '2026-08-15', 3),
('CMD028', 'Perfume delivery', 350.00, 'delivered', '2026-09-03', 4),
('CMD029', 'Desk delivery', 750.00, 'pending', '2026-09-12', 5),
('CMD030', 'Headphones delivery', 280.00, 'delivered', '2026-09-20', 6);
```

## 6. Modification et suppression

```sql
-- Modifier le montant de la livraison CMD001 à 110 DH.
UPDATE deliveries
SET amount = 110.00
WHERE order_reference = "CMD001";

-- Supprimer la livraison CMD002.
DELETE FROM deliveries
WHERE order_reference = "CMD002";

-- Vérifier les livraisons après modification et suppression.
SELECT * FROM deliveries;
```

## 7. Recherche et filtrage

```sql
-- Afficher les livraisons en attente.
SELECT * FROM deliveries
WHERE status = "pending";

-- Afficher les livraisons déjà effectuées.
SELECT * FROM deliveries
WHERE status = "delivered";

-- Afficher les livraisons dont le montant dépasse 500 DH.
SELECT * FROM deliveries
WHERE amount > 500;

-- Afficher les livraisons comprises entre deux dates.
SELECT * FROM deliveries
WHERE delivery_date BETWEEN "2026-01-05" AND "2026-09-20";

-- Afficher les livraisons du livreur numéro 3.
SELECT * FROM deliveries
WHERE courier_id = 3;

-- Rechercher les descriptions qui commencent par la lettre b.
SELECT * FROM deliveries
WHERE description LIKE 'b%';

-- Rechercher les descriptions qui se terminent par la lettre y.
SELECT * FROM deliveries
WHERE description LIKE "%y";

-- Rechercher les descriptions contenant le mot headphones.
SELECT * FROM deliveries
WHERE description LIKE "%headphones%";

-- Trier les livraisons par montant dans l'ordre croissant.
SELECT * FROM deliveries
ORDER BY amount ASC;

-- Afficher les cinq livraisons les plus chères.
SELECT * FROM deliveries
ORDER BY amount DESC
LIMIT 5;

-- Afficher les dix livraisons les plus récentes.
SELECT * FROM deliveries
ORDER BY delivery_date DESC
LIMIT 10;
```

## 8. Statistiques et fonctions d'agrégation

```sql
-- Calculer le montant total de toutes les livraisons.
SELECT SUM(amount) FROM deliveries;

-- Calculer le montant total des livraisons effectuées.
SELECT SUM(amount) FROM deliveries
WHERE status = "delivered";

-- Calculer le montant total des livraisons en attente.
SELECT SUM(amount) FROM deliveries
WHERE status = "pending";

-- Compter le nombre total de livraisons.
SELECT COUNT(*) FROM deliveries;

-- Calculer le montant moyen des livraisons.
SELECT AVG(amount) FROM deliveries;

-- Trouver le montant maximum.
SELECT MAX(amount) FROM deliveries;

-- Trouver le montant minimum.
SELECT MIN(amount) FROM deliveries;

-- Calculer le montant des livraisons effectuées par mois.
SELECT SUM(amount) FROM deliveries
WHERE status = "delivered"
GROUP BY MONTH(delivery_date);

-- Compter les livraisons effectuées par mois.
SELECT COUNT(*) FROM deliveries
WHERE status = "delivered"
GROUP BY MONTH(delivery_date);
```

# 9. BONUS – Requêtes avancées

## 9.1 INNER JOIN

```sql
-- Afficher l'identifiant de chaque livraison,
-- sa référence et le nom du livreur associé.
-- INNER JOIN retourne uniquement les correspondances entre les deux tables.
SELECT deliveries.id, deliveries.order_reference, couriers.name
FROM deliveries
INNER JOIN couriers
ON deliveries.courier_id = couriers.id;
```

## 9.2 LEFT JOIN et COUNT

```sql
-- Afficher chaque livreur avec le nombre de livraisons qui lui sont attribuées.
-- LEFT JOIN conserve tous les livreurs, même sans livraison.
-- COUNT compte les livraisons correspondantes.
SELECT couriers.name, COUNT(deliveries.id)
FROM couriers
LEFT JOIN deliveries
ON couriers.id = deliveries.courier_id
GROUP BY couriers.id, couriers.name;
```

## 9.3 Livreurs sans livraison

```sql
-- Afficher les livreurs qui n'ont aucune livraison.
-- IS NULL permet de détecter l'absence de correspondance.
SELECT couriers.name
FROM couriers
LEFT JOIN deliveries d
ON couriers.id = d.courier_id
WHERE d.id IS NULL;
```

## 9.4 Montant total par livreur

```sql
-- Calculer le montant total des livraisons pour chaque livreur.
-- SUM additionne les montants.
-- GROUP BY regroupe les résultats par livreur.
SELECT couriers.name, SUM(d.amount)
FROM couriers
LEFT JOIN deliveries d
ON couriers.id = d.courier_id
GROUP BY couriers.id, couriers.name;
```

## 9.5 Nombre de livraisons par livreur

```sql
-- Compter le nombre de livraisons de chaque livreur.
-- LEFT JOIN permet de garder aussi les livreurs sans livraison.
SELECT couriers.name, COUNT(d.id)
FROM couriers
LEFT JOIN deliveries d
ON couriers.id = d.courier_id
GROUP BY couriers.id, couriers.name;
```

## 9.6 GROUP BY et HAVING

```sql
-- Afficher les livreurs dont le montant total dépasse 5000 DH.
-- GROUP BY calcule le total pour chaque livreur.
-- HAVING filtre les groupes selon le résultat de SUM.
SELECT couriers.name, SUM(deliveries.amount)
FROM deliveries
LEFT JOIN couriers
ON deliveries.courier_id = couriers.id
GROUP BY couriers.id, couriers.name
HAVING SUM(deliveries.amount) > 5000;
```

## 9.7 Mois ayant le montant total le plus élevé

```sql
-- Calculer le montant total des livraisons pour chaque mois.
-- Trier les résultats du montant le plus élevé au plus faible.
-- LIMIT 1 retourne le mois ayant le total le plus élevé.
SELECT SUM(deliveries.amount), MONTH(deliveries.delivery_date)
FROM deliveries
GROUP BY MONTH(deliveries.delivery_date)
ORDER BY SUM(deliveries.amount) DESC
LIMIT 1;
```

## 9.8 Sous-requête : livraisons supérieures à la moyenne

```sql
-- Afficher les livraisons dont le montant est supérieur à la moyenne.
-- La sous-requête calcule d'abord la moyenne avec AVG.
SELECT * FROM deliveries
WHERE amount > (
    SELECT AVG(amount) FROM deliveries
);
```

## 9.9 Comparaison entre deux mois

```sql
-- Calculer le montant total des livraisons de janvier et février.
-- IN sélectionne les mois 1 et 2.
-- GROUP BY sépare les résultats par mois.
SELECT SUM(amount), MONTH(delivery_date)
FROM deliveries
WHERE MONTH(delivery_date) IN (1, 2)
GROUP BY MONTH(delivery_date);
```

## 10. Vérification du nombre de livraisons

```sql
-- Compter le nombre actuel de livraisons dans la table.
SELECT COUNT(*) FROM deliveries;
```

**Remarque :** après la suppression de CMD002, il reste 29 livraisons si les trente insertions ont été exécutées une seule fois. Il faut ajouter une livraison de remplacement pour conserver au moins 30 livraisons dans la base finale.


**Remarque :** après la suppression de CMD002, il reste 29 livraisons si les trente insertions ont été exécutées une seule fois. Il faut ajouter une livraison de remplacement pour conserver au moins 30 livraisons dans la base finale.

## Auteur:
Abderrahmane lyasi;
