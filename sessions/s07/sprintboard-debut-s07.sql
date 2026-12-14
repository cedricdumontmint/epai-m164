-- sprintboard.sql — état de FIN DE S06 (MariaDB) : types, clés primaires, aucune autre règle.
-- Point de départ de la S07. Si votre script personnel est à jour, gardez le vôtre.
-- Rejouable : il repart de zéro à chaque exécution.

DROP DATABASE IF EXISTS sprintboard;
CREATE DATABASE sprintboard CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE sprintboard;

CREATE TABLE membre (
    id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nom         VARCHAR(60),
    prenom      VARCHAR(60),
    email       VARCHAR(120),
    date_entree DATE,
    actif       BOOLEAN
);

CREATE TABLE projet (
    id              INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nom             VARCHAR(80),
    description     TEXT,
    date_debut      DATE,
    date_fin_prevue DATE,
    statut          VARCHAR(12)
);

CREATE TABLE sprint (
    id         INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    projet_id  INT UNSIGNED,
    numero     SMALLINT UNSIGNED,
    objectif   VARCHAR(200),
    date_debut DATE,
    date_fin   DATE,
    statut     VARCHAR(10)
);

CREATE TABLE epic (
    id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    projet_id   INT UNSIGNED,
    titre       VARCHAR(100),
    description TEXT
);

CREATE TABLE user_story (
    id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    projet_id   INT UNSIGNED,
    epic_id     INT UNSIGNED,
    titre       VARCHAR(150),
    description TEXT,
    points      TINYINT UNSIGNED,
    priorite    TINYINT UNSIGNED,
    statut      VARCHAR(10)
);

CREATE TABLE tache (
    id           INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    story_id     INT UNSIGNED,
    titre        VARCHAR(150),
    estimation_h DECIMAL(4,1),
    statut       VARCHAR(10),
    assigne_a    INT UNSIGNED
);

CREATE TABLE commentaire (
    id         INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    tache_id   INT UNSIGNED,
    auteur_id  INT UNSIGNED,
    date_heure DATETIME,
    texte      TEXT
);
