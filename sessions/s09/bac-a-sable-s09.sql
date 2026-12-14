-- m164 · S09 — Bac à sable : observer ce que devient un enfant quand on supprime son parent.
-- Base jetable « sprintboard_bac » : elle n'a aucun lien avec votre base de travail.
-- Rejouable à volonté : le script repart de zéro à chaque exécution.

DROP DATABASE IF EXISTS sprintboard_bac;
CREATE DATABASE sprintboard_bac CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE sprintboard_bac;

CREATE TABLE projet (
    id  INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(80) NOT NULL
);

-- Trois tables enfants, trois comportements différents pour la même clé étrangère.
CREATE TABLE sprint_r (
    id        INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    projet_id INT UNSIGNED NOT NULL,
    objectif  VARCHAR(100) NOT NULL,
    CONSTRAINT fk_sprint_r_projet FOREIGN KEY (projet_id) REFERENCES projet (id) ON DELETE RESTRICT
);

CREATE TABLE epic_c (
    id        INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    projet_id INT UNSIGNED NOT NULL,
    titre     VARCHAR(100) NOT NULL,
    CONSTRAINT fk_epic_c_projet FOREIGN KEY (projet_id) REFERENCES projet (id) ON DELETE CASCADE
);

CREATE TABLE story_n (
    id        INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    projet_id INT UNSIGNED,
    titre     VARCHAR(150) NOT NULL,
    CONSTRAINT fk_story_n_projet FOREIGN KEY (projet_id) REFERENCES projet (id) ON DELETE SET NULL
);

INSERT INTO projet (nom) VALUES ('Portail Clients'), ('App Mobile Cantine');

INSERT INTO sprint_r (projet_id, objectif) VALUES
    (1, 'Fondations du portail'),
    (1, 'Authentification');

INSERT INTO epic_c (projet_id, titre) VALUES
    (1, 'Authentification'),
    (1, 'Tableau de bord');

INSERT INTO story_n (projet_id, titre) VALUES
    (1, 'Se connecter avec e-mail et mot de passe'),
    (1, 'Afficher le tableau de bord'),
    (1, 'Réinitialiser son mot de passe');
