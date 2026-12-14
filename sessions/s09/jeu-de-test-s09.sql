-- m164 · S09 — Jeu de test minimal pour vérifier les comportements ON DELETE.
-- À exécuter UNE fois, quand vos 10 tables existent. Les INSERT seront expliqués en S11 :
-- aujourd'hui on se contente de les exécuter. Pour recommencer : rejouez votre script
-- sprintboard.sql (il repart de zéro), puis ce fichier.

USE sprintboard;

INSERT INTO membre (nom, prenom, email, date_entree) VALUES
    ('Overney',  'Laure', 'laure.overney@pixelwerk.ch',  '2022-08-15'),
    ('Brülhart', 'Marc',  'marc.bruelhart@pixelwerk.ch', '2023-02-01'),
    ('Jaquet',   'Élodie','elodie.jaquet@pixelwerk.ch',  '2024-09-02');

INSERT INTO dossier_rh (membre_id, date_naissance, no_avs, taux_activite, salaire_mensuel) VALUES
    (1, '1985-04-12', '756.0000.0000.01', 100, 9200.00),
    (3, '1999-11-03', '756.0000.0000.02',  80, 6100.00);

INSERT INTO projet (nom, date_debut, date_fin_prevue, statut) VALUES
    ('Portail Clients', '2026-09-07', '2027-01-29', 'en_cours');

INSERT INTO participation (membre_id, projet_id, role) VALUES
    (1, 1, 'product_owner'),
    (2, 1, 'scrum_master'),
    (3, 1, 'developpeur');

INSERT INTO sprint (projet_id, numero, objectif, date_debut, date_fin, statut) VALUES
    (1, 1, 'Fondations du portail', '2026-09-07', '2026-09-18', 'termine'),
    (1, 2, 'Authentification',      '2026-09-21', '2026-10-02', 'en_cours');

INSERT INTO epic (projet_id, titre) VALUES
    (1, 'Authentification');

INSERT INTO user_story (projet_id, epic_id, titre, points, priorite, statut) VALUES
    (1, 1, 'Se connecter avec e-mail et mot de passe', 5, 2, 'en_cours'),
    (1, 1, 'Réinitialiser son mot de passe',           3, 3, 'backlog');

-- La story 1 n'est pas terminée au bout du sprint 1 : elle déborde sur le sprint 2.
INSERT INTO sprint_story (sprint_id, story_id) VALUES
    (1, 1),
    (2, 1),
    (2, 2);

-- Tâche 1 = tâche parente ; tâches 2 et 3 = ses sous-tâches.
INSERT INTO tache (story_id, tache_parent_id, titre, estimation_h, statut, assigne_a) VALUES
    (1, NULL, 'Réaliser le formulaire de connexion', 4.0, 'en_cours', 3),
    (1, 1,    'Valider le format de l''e-mail',      1.5, 'a_faire',  3),
    (1, 1,    'Afficher les messages d''erreur',     2.0, 'a_faire',  NULL);

INSERT INTO commentaire (tache_id, auteur_id, texte) VALUES
    (1, 2, 'Pensez à l''accessibilité du formulaire.');
