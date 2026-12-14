-- Jeu de données minimal pour les tests de violation de la S08.
-- À exécuter sur une base FRAÎCHE (rejouez d'abord sprintboard.sql) : les identifiants
-- 1, 2, 3… sont attribués dans l'ordre d'insertion. Compatible MariaDB et PostgreSQL.
-- (Ce n'est PAS le peuplement officiel de la S11 : il sert uniquement à tester.)

INSERT INTO membre (nom, prenom, email, date_entree) VALUES
    ('Overney',  'Laure', 'laure.overney@pixelwerk.ch',  '2023-03-01'),
    ('Brülhart', 'Marc',  'marc.bruelhart@pixelwerk.ch', '2022-08-15'),
    ('Jaquet',   'Élodie','elodie.jaquet@pixelwerk.ch',  '2024-01-08');

INSERT INTO projet (nom, date_debut, date_fin_prevue, statut) VALUES
    ('Portail Clients',    '2026-09-07', '2027-01-29', 'en_cours'),
    ('App Mobile Cantine', '2027-02-01', '2027-06-25', 'planifie');

INSERT INTO sprint (projet_id, numero, objectif, date_debut, date_fin, statut) VALUES
    (1, 1, 'Connexion des clients', '2026-09-07', '2026-09-18', 'termine');

INSERT INTO epic (projet_id, titre) VALUES
    (1, 'Authentification');

INSERT INTO user_story (projet_id, epic_id, titre, points, priorite, statut) VALUES
    (1, 1, 'Se connecter avec son e-mail et un mot de passe', 3, 2, 'en_cours');

INSERT INTO tache (story_id, titre, estimation_h, statut, assigne_a) VALUES
    (1, 'Écrire le formulaire de connexion', 4.5, 'en_cours', 3);
