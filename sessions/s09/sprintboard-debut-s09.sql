-- m164 · S09 — État de départ : fin de la session 08 (7 tables, contraintes simples).
-- Si votre propre script est à jour, ignorez ce fichier. Sinon, exécutez-le tel quel
-- pour repartir d'une base saine. Les clés étrangères n'ont pas encore de clause ON DELETE.
-- Script rejouable : il repart de zéro à chaque exécution.

DROP DATABASE IF EXISTS sprintboard;
CREATE DATABASE sprintboard CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE sprintboard;

CREATE TABLE membre (
    id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nom         VARCHAR(60)  NOT NULL,
    prenom      VARCHAR(60)  NOT NULL,
    email       VARCHAR(120) NOT NULL UNIQUE,
    date_entree DATE         NOT NULL,
    actif       BOOLEAN      NOT NULL DEFAULT TRUE
);

CREATE TABLE projet (
    id              INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nom             VARCHAR(80) NOT NULL UNIQUE,
    description     TEXT,
    date_debut      DATE        NOT NULL,
    date_fin_prevue DATE,
    statut          VARCHAR(12) NOT NULL DEFAULT 'planifie',
    CONSTRAINT chk_projet_statut CHECK (statut IN ('planifie','en_cours','termine','archive')),
    CONSTRAINT chk_projet_dates  CHECK (date_fin_prevue IS NULL OR date_fin_prevue >= date_debut)
);

CREATE TABLE sprint (
    id         INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    projet_id  INT UNSIGNED      NOT NULL,
    numero     SMALLINT UNSIGNED NOT NULL,
    objectif   VARCHAR(200)      NOT NULL,
    date_debut DATE              NOT NULL,
    date_fin   DATE              NOT NULL,
    statut     VARCHAR(10)       NOT NULL DEFAULT 'planifie',
    CONSTRAINT uq_sprint_numero  UNIQUE (projet_id, numero),
    CONSTRAINT chk_sprint_statut CHECK (statut IN ('planifie','en_cours','termine')),
    CONSTRAINT chk_sprint_dates  CHECK (date_fin > date_debut),
    CONSTRAINT fk_sprint_projet  FOREIGN KEY (projet_id) REFERENCES projet (id)
);

CREATE TABLE epic (
    id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    projet_id   INT UNSIGNED NOT NULL,
    titre       VARCHAR(100) NOT NULL,
    description TEXT,
    CONSTRAINT fk_epic_projet FOREIGN KEY (projet_id) REFERENCES projet (id)
);

CREATE TABLE user_story (
    id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    projet_id   INT UNSIGNED     NOT NULL,
    epic_id     INT UNSIGNED,
    titre       VARCHAR(150)     NOT NULL,
    description TEXT,
    points      TINYINT UNSIGNED,
    priorite    TINYINT UNSIGNED NOT NULL DEFAULT 3,
    statut      VARCHAR(10)      NOT NULL DEFAULT 'backlog',
    CONSTRAINT chk_story_points   CHECK (points IN (1,2,3,5,8,13,21)),
    CONSTRAINT chk_story_priorite CHECK (priorite BETWEEN 1 AND 5),
    CONSTRAINT chk_story_statut   CHECK (statut IN ('backlog','pret','en_cours','termine')),
    CONSTRAINT fk_story_projet FOREIGN KEY (projet_id) REFERENCES projet (id),
    CONSTRAINT fk_story_epic   FOREIGN KEY (epic_id)   REFERENCES epic (id)
);

CREATE TABLE tache (
    id           INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    story_id     INT UNSIGNED  NOT NULL,
    titre        VARCHAR(150)  NOT NULL,
    estimation_h DECIMAL(4,1),
    statut       VARCHAR(10)   NOT NULL DEFAULT 'a_faire',
    assigne_a    INT UNSIGNED,
    CONSTRAINT chk_tache_estimation CHECK (estimation_h > 0),
    CONSTRAINT chk_tache_statut     CHECK (statut IN ('a_faire','en_cours','fait')),
    CONSTRAINT fk_tache_story  FOREIGN KEY (story_id)  REFERENCES user_story (id),
    CONSTRAINT fk_tache_membre FOREIGN KEY (assigne_a) REFERENCES membre (id)
);

CREATE TABLE commentaire (
    id         INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    tache_id   INT UNSIGNED NOT NULL,
    auteur_id  INT UNSIGNED NOT NULL,
    date_heure DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    texte      TEXT         NOT NULL,
    CONSTRAINT fk_commentaire_tache  FOREIGN KEY (tache_id)  REFERENCES tache (id),
    CONSTRAINT fk_commentaire_auteur FOREIGN KEY (auteur_id) REFERENCES membre (id)
);
