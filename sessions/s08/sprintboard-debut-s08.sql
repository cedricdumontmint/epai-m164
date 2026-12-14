-- sprintboard.sql — état de FIN DE S07 (MariaDB) : PRIMARY KEY, NOT NULL, UNIQUE, DEFAULT.
-- Point de départ de la S08 : on y ajoute CHECK et FOREIGN KEY.
-- Rejouable : il repart de zéro à chaque exécution.

DROP DATABASE IF EXISTS sprintboard;
CREATE DATABASE sprintboard CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE sprintboard;

CREATE TABLE membre (
    id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nom         VARCHAR(60)  NOT NULL,
    prenom      VARCHAR(60)  NOT NULL,
    email       VARCHAR(120) NOT NULL,
    date_entree DATE         NOT NULL,
    actif       BOOLEAN      NOT NULL DEFAULT TRUE,
    CONSTRAINT uq_membre_email UNIQUE (email)
);

CREATE TABLE projet (
    id              INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nom             VARCHAR(80) NOT NULL,
    description     TEXT,
    date_debut      DATE        NOT NULL,
    date_fin_prevue DATE,
    statut          VARCHAR(12) NOT NULL DEFAULT 'planifie',
    CONSTRAINT uq_projet_nom UNIQUE (nom)
);

CREATE TABLE sprint (
    id         INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    projet_id  INT UNSIGNED      NOT NULL,
    numero     SMALLINT UNSIGNED NOT NULL,
    objectif   VARCHAR(200)      NOT NULL,
    date_debut DATE              NOT NULL,
    date_fin   DATE              NOT NULL,
    statut     VARCHAR(10)       NOT NULL DEFAULT 'planifie',
    CONSTRAINT uq_sprint_numero UNIQUE (projet_id, numero)
);

CREATE TABLE epic (
    id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    projet_id   INT UNSIGNED NOT NULL,
    titre       VARCHAR(100) NOT NULL,
    description TEXT
);

CREATE TABLE user_story (
    id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    projet_id   INT UNSIGNED     NOT NULL,
    epic_id     INT UNSIGNED,
    titre       VARCHAR(150)     NOT NULL,
    description TEXT,
    points      TINYINT UNSIGNED,
    priorite    TINYINT UNSIGNED NOT NULL DEFAULT 3,
    statut      VARCHAR(10)      NOT NULL DEFAULT 'backlog'
);

CREATE TABLE tache (
    id           INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    story_id     INT UNSIGNED NOT NULL,
    titre        VARCHAR(150) NOT NULL,
    estimation_h DECIMAL(4,1),
    statut       VARCHAR(10)  NOT NULL DEFAULT 'a_faire',
    assigne_a    INT UNSIGNED
);

CREATE TABLE commentaire (
    id         INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    tache_id   INT UNSIGNED NOT NULL,
    auteur_id  INT UNSIGNED NOT NULL,
    date_heure DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    texte      TEXT         NOT NULL
);
