-- sprintboard.sql — état de FIN DE S07 (PostgreSQL) : PRIMARY KEY, NOT NULL, UNIQUE, DEFAULT.
-- Exécution : docker exec -i m164-postgres psql -U apprenti -d postgres < sprintboard-debut-s08-postgres.sql
-- Rejouable : il repart de zéro à chaque exécution.

DROP DATABASE IF EXISTS sprintboard;
CREATE DATABASE sprintboard;
\connect sprintboard

CREATE TABLE membre (
    id          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nom         VARCHAR(60)  NOT NULL,
    prenom      VARCHAR(60)  NOT NULL,
    email       VARCHAR(120) NOT NULL,
    date_entree DATE         NOT NULL,
    actif       BOOLEAN      NOT NULL DEFAULT TRUE,
    CONSTRAINT uq_membre_email UNIQUE (email)
);

CREATE TABLE projet (
    id              INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nom             VARCHAR(80) NOT NULL,
    description     TEXT,
    date_debut      DATE        NOT NULL,
    date_fin_prevue DATE,
    statut          VARCHAR(12) NOT NULL DEFAULT 'planifie',
    CONSTRAINT uq_projet_nom UNIQUE (nom)
);

CREATE TABLE sprint (
    id         INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    projet_id  INTEGER      NOT NULL,
    numero     SMALLINT     NOT NULL,
    objectif   VARCHAR(200) NOT NULL,
    date_debut DATE         NOT NULL,
    date_fin   DATE         NOT NULL,
    statut     VARCHAR(10)  NOT NULL DEFAULT 'planifie',
    CONSTRAINT uq_sprint_numero UNIQUE (projet_id, numero)
);

CREATE TABLE epic (
    id          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    projet_id   INTEGER      NOT NULL,
    titre       VARCHAR(100) NOT NULL,
    description TEXT
);

CREATE TABLE user_story (
    id          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    projet_id   INTEGER      NOT NULL,
    epic_id     INTEGER,
    titre       VARCHAR(150) NOT NULL,
    description TEXT,
    points      SMALLINT,
    priorite    SMALLINT     NOT NULL DEFAULT 3,
    statut      VARCHAR(10)  NOT NULL DEFAULT 'backlog'
);

CREATE TABLE tache (
    id           INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    story_id     INTEGER      NOT NULL,
    titre        VARCHAR(150) NOT NULL,
    estimation_h NUMERIC(4,1),
    statut       VARCHAR(10)  NOT NULL DEFAULT 'a_faire',
    assigne_a    INTEGER
);

CREATE TABLE commentaire (
    id         INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    tache_id   INTEGER   NOT NULL,
    auteur_id  INTEGER   NOT NULL,
    date_heure TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    texte      TEXT      NOT NULL
);
