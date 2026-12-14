-- ============================================================
-- SprintBoard — version PostgreSQL de votre script
-- À exécuter avec psql, connecté à la base « postgres » :
--   docker exec -i m164-postgres psql -U apprenti -d postgres < sprintboard-pg.sql
-- ============================================================

DROP DATABASE IF EXISTS sprintboard;
CREATE DATABASE sprintboard;
\connect sprintboard

-- À vous : portez ici vos 7 tables (exercice 5).
