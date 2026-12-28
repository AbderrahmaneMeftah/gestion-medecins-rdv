# Modèle logique des données (MLD)

![MLD de la base gestion_rdv](MLD_gestion_rdv.png)

Le modèle source MySQL Workbench est disponible dans [gestion_rdv.mwb](gestion_rdv.mwb).

## Schéma relationnel

Notation : la clé primaire est placée en premier, et les clés étrangères sont préfixées par `#`.

- **SPECIALITE** (<u>id_specialite</u>, libelle)
- **UTILISATEUR** (<u>id_utilisateur</u>, email, mot_de_passe, roles, nom, prenom, telephone)
- **MEDECIN** (<u>id_medecin</u>, adresse_cabinet, #id_utilisateur, #id_specialite)
- **PATIENT** (<u>id_patient</u>, date_naissance, #id_utilisateur)
- **CRENEAU** (<u>id_creneau</u>, date_creneau, heure_debut, heure_fin, est_disponible, #id_medecin)
- **RENDEZ_VOUS** (<u>id_rdv</u>, date_creation, motif, statut, lien_teleconsultation, #id_patient, #id_creneau)

## Relations et cardinalités

| Relation | Cardinalité | Mise en œuvre |
|---|---|---|
| specialite – medecin | 1:N | `medecin.id_specialite` |
| utilisateur – medecin | 1:1 | `medecin.id_utilisateur` (UNIQUE) |
| utilisateur – patient | 1:1 | `patient.id_utilisateur` (UNIQUE) |
| medecin – creneau | 1:N | `creneau.id_medecin` |
| patient – rendez_vous | 1:N | `rendez_vous.id_patient` |
| creneau – rendez_vous | 1:N | `rendez_vous.id_creneau` |

Les relations 1:1 sont obtenues grâce à une contrainte `UNIQUE` sur la clé étrangère.

## Choix de conception

- **UTILISATEUR** contient les informations de connexion pour les trois rôles (administrateur, médecin, patient). MEDECIN et PATIENT y sont rattachés par une relation 1:1.
- **RENDEZ_VOUS** atteint le médecin à travers **CRENEAU**. La table ne contient donc pas de `id_medecin`, ce qui évite une redondance.
- `rendez_vous.id_creneau` n'a pas de contrainte `UNIQUE` : un créneau annulé peut être réservé de nouveau et l'historique est conservé. L'application vérifie qu'il n'existe qu'un seul rendez-vous actif par créneau (règle de gestion 3).
- Le type `ENUM` sur `rendez_vous.statut` limite les valeurs à : en attente, confirmé, annulé, terminé (règle de gestion 6).

## Script SQL

Le script de création de la base se trouve dans [../database/schema.sql](../database/schema.sql).
