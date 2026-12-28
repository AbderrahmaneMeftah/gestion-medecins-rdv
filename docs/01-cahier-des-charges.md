# Cahier des charges : Gestion des médecins et rendez-vous

## 1. Contexte

Dans beaucoup de cabinets médicaux, la prise de rendez-vous se fait encore par téléphone ou sur un registre papier. Cela entraîne des oublis, des doubles réservations et une perte de temps pour la secrétaire, le médecin et le patient.

## 2. Objectif

Développer une application web permettant aux patients de trouver un médecin et réserver un rendez-vous en ligne, et aux médecins de gérer leur planning.

## 3. Acteurs

| Acteur | Rôle |
|---|---|
| Administrateur | Gère les médecins, les spécialités et supervise la plateforme |
| Médecin | Gère ses disponibilités et ses rendez-vous |
| Patient | S'inscrit, recherche un médecin et réserve un rendez-vous |

## 4. Besoins fonctionnels

### Commun

- S'authentifier (connexion / déconnexion).

### Administrateur

- CRUD médecins
- CRUD spécialités
- Consulter la liste des patients et de tous les rendez-vous

### Médecin

- Définir ses créneaux de disponibilité (date, heure début, heure fin)
- Consulter ses rendez-vous
- Confirmer, annuler ou marquer un rendez-vous comme terminé

### Patient

- Créer un compte et modifier son profil
- Rechercher un médecin par nom ou spécialité
- Réserver un rendez-vous sur un créneau libre
- Consulter et annuler ses rendez-vous

## 5. Règles de gestion

1. Un médecin appartient à une seule spécialité ; une spécialité regroupe plusieurs médecins.
2. Un médecin propose plusieurs créneaux.
3. Un créneau ne peut avoir qu'un seul rendez-vous actif (non annulé) à la fois ; après une annulation, il redevient disponible.
4. Un rendez-vous concerne un seul patient et un seul médecin.
5. Un patient peut avoir plusieurs rendez-vous.
6. Statuts d'un rendez-vous : en attente, confirmé, annulé, terminé.
7. Un patient ne peut pas réserver un créneau passé ou déjà pris.

## 6. Besoins non fonctionnels

| Catégorie | Exigence |
|---|---|
| Sécurité | Mots de passe hachés, accès selon le rôle (`ROLE_ADMIN`, `ROLE_MEDECIN`, `ROLE_PATIENT`), protection CSRF des formulaires |
| Ergonomie | Interface simple et responsive |
| Fiabilité | Validation des données saisies |

## 7. Contraintes techniques

| Élément | Choix |
|---|---|
| Back-end | PHP 8.2+, Symfony 7.4 (Doctrine ORM, Twig, Security) |
| Base de données | MySQL (phpMyAdmin) |
| Front-end | Twig + Bootstrap |
| Environnement | XAMPP, Composer, Symfony CLI |

## 8. Bonus (optionnels)

- Notification par email lors de la réservation et de l'annulation (Symfony Mailer).
- Téléconsultation : lien de visioconférence ajouté au rendez-vous.
