-- Script de débogage (S08) : il contient des erreurs. Votre mission : le faire passer
-- de bout en bout SANS erreur, puis vérifier que les règles fonctionnent vraiment.
-- Il travaille dans une base à part (sprintboard_debug) : votre vrai script n'est pas touché.
-- Exécution : docker exec -i m164-mariadb mariadb -u apprenti -pm164lab < sprintboard-casse-s08.sql

DROP DATABASE IF EXISTS sprintboard_debug;
CREATE DATABASE sprintboard_debug CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE sprintboard_debug;

CREATE TABLE projet (
    id  INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(80) NOT NULL
);

CREATE TABLE user_story (
    id        INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    projet_id INT UNSIGNED NOT NULL,
    epic_id   INT UNSIGNED,
    titre     VARCHAR(150) NOT NULL,
    CONSTRAINT fk_story_projet FOREIGN KEY (projet_id) REFERENCES projet (id),
    CONSTRAINT fk_story_epic   FOREIGN KEY (epic_id)   REFERENCES epic (id)
);

CREATE TABLE epic (
    id        INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    projet_id INT NOT NULL,
    titre     VARCHAR(100) NOT NULL,
    CONSTRAINT fk_story_projet FOREIGN KEY (projet_id) REFERENCES projet (id)
);

CREATE TABLE tache (
    id       INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    story_id INT UNSIGNED NOT NULL,
    titre    VARCHAR(150) NOT NULL,
    statut   VARCHAR(10)  NOT NULL DEFAULT 'a_faire',
    CONSTRAINT chk_tache_statut CHECK (statut IN ('a_faire', 'en_cours', 'termine')),
    CONSTRAINT fk_tache_story   FOREIGN KEY (story_id) REFERENCES user_story (titre)
);
