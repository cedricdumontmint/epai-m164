-- ============================================================
-- SprintBoard — script de départ de secours pour la session 06
-- (état de votre script à la fin de la session 05 : membre + projet)
--
-- À n'utiliser QUE si votre propre sprintboard.sql de la session 05
-- ne fonctionne pas. Sinon, continuez avec le vôtre !
-- ============================================================

DROP DATABASE IF EXISTS sprintboard;
CREATE DATABASE sprintboard CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE sprintboard;

-- ------------------------------------------------------------
-- Table membre (session 05)
-- ------------------------------------------------------------
CREATE TABLE membre (
    id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nom         VARCHAR(60),
    prenom      VARCHAR(60),
    email       VARCHAR(120),
    date_entree DATE,
    actif       BOOLEAN
);

-- ------------------------------------------------------------
-- Table projet (session 05)
-- ------------------------------------------------------------
CREATE TABLE projet (
    id              INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nom             VARCHAR(80),
    description     TEXT,
    date_debut      DATE,
    date_fin_prevue DATE,
    statut          VARCHAR(12)
);

-- ------------------------------------------------------------
-- Table sprint   (exercice 2)
-- ------------------------------------------------------------
-- À vous d'écrire le CREATE TABLE.


-- ------------------------------------------------------------
-- Table epic     (exercice 2)
-- ------------------------------------------------------------
-- À vous d'écrire le CREATE TABLE.


-- ------------------------------------------------------------
-- Table user_story   (exercice 3)
-- ------------------------------------------------------------
-- À vous d'écrire le CREATE TABLE.


-- ------------------------------------------------------------
-- Table tache        (exercice 3)
-- ------------------------------------------------------------
-- À vous d'écrire le CREATE TABLE.


-- ------------------------------------------------------------
-- Table commentaire  (exercice 4)
-- ------------------------------------------------------------
-- À vous d'écrire le CREATE TABLE.
