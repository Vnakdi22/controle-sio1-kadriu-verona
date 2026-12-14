-- Suppression et création de la base de données
DROP DATABASE IF EXISTS facturation;

CREATE DATABASE facturation
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE facturation;

-- Table des clients
CREATE TABLE clients (
    id_client INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100),
    adresse VARCHAR(255),
    code_postal CHAR(5),
    ville VARCHAR(100),
    email VARCHAR(150) UNIQUE,
    telephone VARCHAR(20),
    date_creation DATE
);

-- Table des factures
CREATE TABLE factures (
    id_facture INT AUTO_INCREMENT PRIMARY KEY,
    numero VARCHAR(30) NOT NULL UNIQUE,
    date_facture DATE NOT NULL,
    date_echeance DATE,
    id_client INT NOT NULL,
    FOREIGN KEY (id_client) REFERENCES clients(id_client)
);

-- Table des lignes de factures
CREATE TABLE factures_lignes (
    id_ligne INT AUTO_INCREMENT PRIMARY KEY,
    id_facture INT NOT NULL,
    designation VARCHAR(255) NOT NULL,
    quantite DECIMAL(10,2) NOT NULL,
    prix_unitaire_ht DECIMAL(10,2) NOT NULL,
    taux_tva DECIMAL(5,2) NOT NULL,
    FOREIGN KEY (id_facture) REFERENCES factures(id_facture)
)