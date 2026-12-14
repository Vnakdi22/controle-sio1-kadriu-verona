USE facturation;

-- Insertion de 10 clients
INSERT INTO clients
(nom, prenom, adresse, code_postal, ville, email, telephone, date_creation)
VALUES
('Dupont', 'Marie', '10 rue Victor Hugo', '84000', 'Avignon', 'marie.dupont@mail.fr', '0600000001', '2026-01-10'),
('Martin', 'Lucas', '5 rue de Paris', '75001', 'Paris', 'lucas.martin@mail.fr', '0600000002', '2026-01-11'),
('Bernard', 'Sophie', '12 avenue Jean Jaures', '13001', 'Marseille', 'sophie.bernard@mail.fr', '0600000003', '2026-01-12'),
('Petit', 'Thomas', '8 rue Nationale', '69001', 'Lyon', 'thomas.petit@mail.fr', '0600000004', '2026-01-13'),
('Robert', 'Emma', '3 place de la Mairie', '84000', 'Avignon', 'emma.robert@mail.fr', '0600000005', '2026-01-14'),
('Richard', 'Hugo', '15 rue du Port', '33000', 'Bordeaux', 'hugo.richard@mail.fr', '0600000006', '2026-01-15'),
('Durand', 'Lea', '20 rue des Fleurs', '31000', 'Toulouse', 'lea.durand@mail.fr', '0600000007', '2026-01-16'),
('Moreau', 'Nathan', '7 boulevard Victor', '59000', 'Lille', 'nathan.moreau@mail.fr', '0600000008', '2026-01-17'),
('Simon', 'Jade', '9 rue Pasteur', '06000', 'Nice', 'jade.simon@mail.fr', '0600000009', '2026-01-18'),
('Laurent', 'Adam', '4 rue de la Gare', '67000', 'Strasbourg', 'adam.laurent@mail.fr', '0600000010', '2026-01-19');

-- Insertion de 5 factures pour 5 clients différents
INSERT INTO factures
(numero, date_facture, date_echeance, id_client)
VALUES
('FA-2026-0001', '2026-02-01', '2026-03-01', 1),
('FA-2026-0002', '2026-02-02', '2026-03-02', 2),
('FA-2026-0003', '2026-02-03', '2026-03-03', 3),
('FA-2026-0004', '2026-02-04', '2026-03-04', 4),
('FA-2026-0005', '2026-02-05', '2026-03-05', 5);

-- Lignes des factures
INSERT INTO factures_lignes
(id_facture, designation, quantite, prix_unitaire_ht, taux_tva)
VALUES
-- Facture 1 : une ligne
(1, 'Ordinateur', 1, 800.00, 20),

-- Facture 2 : deux lignes
(2, 'Clavier', 2, 25.00, 20),
(2, 'Souris', 1, 15.00, 20),

-- Facture 3 : trois lignes
(3, 'Ecran', 2, 150.00, 20),
(3, 'Cable HDMI', 3, 10.00, 20),
(3, 'Support écran', 1, 35.00, 20),

-- Facture 4 : une ligne
(4, 'Imprimante', 1, 120.00, 20),

-- Facture 5 : deux lignes
(5, 'Disque dur', 2, 70.00, 20),
(5, 'Cle USB', 3, 12.00, 20);

-- Vérification : numéro, client et montant total HT
SELECT
    f.numero,
    c.nom,
    c.prenom,
    SUM(fl.quantite * fl.prix_unitaire_ht) AS total_ht
FROM factures f
JOIN clients c ON f.id_client = c.id_client
JOIN factures_lignes fl ON f.id_facture = fl.id_facture
GROUP BY f.id_facture, f.numero, c.nom, c.prenom
ORDER BY f.id_facture;