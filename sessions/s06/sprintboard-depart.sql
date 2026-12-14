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

-- ------------------------------------------------------------
-- Exercice 2 : tables sprint et epic
-- ------------------------------------------------------------


-- ------------------------------------------------------------
-- Exercice 3 : tables user_story et tache
-- ------------------------------------------------------------


-- ------------------------------------------------------------
-- Exercice 4 : table commentaire
-- ------------------------------------------------------------
