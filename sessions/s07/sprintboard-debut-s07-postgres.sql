-- sprintboard.sql — état de FIN DE S06 (PostgreSQL) : types, clés primaires, aucune autre règle.
-- Exécution : docker exec -i m164-postgres psql -U apprenti -d postgres < sprintboard-debut-s07-postgres.sql
-- Rejouable : il repart de zéro à chaque exécution.

DROP DATABASE IF EXISTS sprintboard;
CREATE DATABASE sprintboard;
\connect sprintboard

CREATE TABLE membre (
    id          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nom         VARCHAR(60),
    prenom      VARCHAR(60),
    email       VARCHAR(120),
    date_entree DATE,
    actif       BOOLEAN
);

CREATE TABLE projet (
    id              INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nom             VARCHAR(80),
    description     TEXT,
    date_debut      DATE,
    date_fin_prevue DATE,
    statut          VARCHAR(12)
);

CREATE TABLE sprint (
    id         INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    projet_id  INTEGER,
    numero     SMALLINT,
    objectif   VARCHAR(200),
    date_debut DATE,
    date_fin   DATE,
    statut     VARCHAR(10)
);

CREATE TABLE epic (
    id          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    projet_id   INTEGER,
    titre       VARCHAR(100),
    description TEXT
);

CREATE TABLE user_story (
    id          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    projet_id   INTEGER,
    epic_id     INTEGER,
    titre       VARCHAR(150),
    description TEXT,
    points      SMALLINT,
    priorite    SMALLINT,
    statut      VARCHAR(10)
);

CREATE TABLE tache (
    id           INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    story_id     INTEGER,
    titre        VARCHAR(150),
    estimation_h NUMERIC(4,1),
    statut       VARCHAR(10),
    assigne_a    INTEGER
);

CREATE TABLE commentaire (
    id         INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    tache_id   INTEGER,
    auteur_id  INTEGER,
    date_heure TIMESTAMP,
    texte      TEXT
);
