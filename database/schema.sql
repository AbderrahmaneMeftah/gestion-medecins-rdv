-- =============================================================
-- Projet : Gestion des médecins et rendez-vous (EMSI 3IIR)
-- Script de création de la base de données gestion_rdv (MySQL)
-- Correspond au MLD décrit dans docs/03-MLD.md
-- =============================================================

CREATE DATABASE IF NOT EXISTS gestion_rdv;
USE gestion_rdv;

CREATE TABLE specialite (
    id_specialite INT AUTO_INCREMENT PRIMARY KEY,
    libelle VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE utilisateur (
    id_utilisateur INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(180) NOT NULL UNIQUE,
    mot_de_passe VARCHAR(255) NOT NULL,
    roles VARCHAR(50) NOT NULL,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    telephone VARCHAR(20)
);

CREATE TABLE medecin (
    id_medecin INT AUTO_INCREMENT PRIMARY KEY,
    adresse_cabinet VARCHAR(255),
    id_utilisateur INT NOT NULL UNIQUE,
    id_specialite INT NOT NULL,
    FOREIGN KEY (id_utilisateur) REFERENCES utilisateur(id_utilisateur) ON DELETE CASCADE,
    FOREIGN KEY (id_specialite) REFERENCES specialite(id_specialite) ON DELETE RESTRICT
);

CREATE TABLE patient (
    id_patient INT AUTO_INCREMENT PRIMARY KEY,
    date_naissance DATE,
    id_utilisateur INT NOT NULL UNIQUE,
    FOREIGN KEY (id_utilisateur) REFERENCES utilisateur(id_utilisateur) ON DELETE CASCADE
);

CREATE TABLE creneau (
    id_creneau INT AUTO_INCREMENT PRIMARY KEY,
    date_creneau DATE NOT NULL,
    heure_debut TIME NOT NULL,
    heure_fin TIME NOT NULL,
    est_disponible BOOLEAN NOT NULL DEFAULT TRUE,
    id_medecin INT NOT NULL,
    FOREIGN KEY (id_medecin) REFERENCES medecin(id_medecin) ON DELETE CASCADE
);

CREATE TABLE rendez_vous (
    id_rdv INT AUTO_INCREMENT PRIMARY KEY,
    date_creation DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    motif VARCHAR(255),
    statut ENUM('en_attente','confirme','annule','termine') NOT NULL DEFAULT 'en_attente',
    lien_teleconsultation VARCHAR(255),
    id_patient INT NOT NULL,
    id_creneau INT NOT NULL UNIQUE,
    FOREIGN KEY (id_patient) REFERENCES patient(id_patient) ON DELETE CASCADE,
    FOREIGN KEY (id_creneau) REFERENCES creneau(id_creneau) ON DELETE CASCADE
);
