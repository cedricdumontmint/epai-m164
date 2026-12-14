# epai-m164 — Créer des bases de données et y insérer des données

Cours du module ICT 164 pour apprenti·e·s informaticien·ne·s CFC.
**Tous les supports** sont publiés ici, session après session : théorie,
présentations, exercices et jeux de données.

Fil rouge : vous construisez la base de données de **SprintBoard**, l'outil de
gestion de projets agiles de l'entreprise fictive **Pixelwerk SA** (Fribourg).

## Avant de commencer (session 1)

1. Installez Git.
2. Installez Docker (Docker Desktop sous Windows et macOS, Docker Engine sous Linux).
3. Clonez ce dépôt : `git clone https://github.com/cedricdumontmint/epai-m164.git`
4. Choisissez un éditeur pour vos notes Markdown : tout éditeur de texte convient ; [Visual Studio Code](https://code.visualstudio.com) (gratuit) affiche en plus un aperçu des fichiers `.md`.

Aucun compte n'est nécessaire : ce dépôt est public. À chaque session : `git pull`
pour récupérer les nouveaux documents. **Ne modifiez pas cette copie** : copiez un
fichier ailleurs avant de le changer.

À la **session 5**, quand vous écrirez votre premier script SQL, vous créerez votre propre
dépôt personnel (`epai-m164-travaux`) et vous y **relierez cette copie** : le cours restera
votre source (`origin`, `git pull --no-edit`), et votre dépôt recevra votre travail
(`perso`, `git push`), dans le dossier `travaux/`.

## Organisation

- `sessions/sNN/` — pour chaque session : théorie (PDF), présentation (HTML,
  s'ouvre dans le navigateur), exercices (PDF) et fichiers de départ
- `data/sNN/` — jeux de données de la session
- `memento/` — le **mémento SQL** : les commandes des sessions publiées, avec exemples (MariaDB et PostgreSQL), en PDF et en application (`…-app.html`, à ouvrir dans le navigateur, hors ligne : recherche, mode « Prédire »)
- `labs/` — l'environnement de TP : MariaDB, Adminer, PostgreSQL et pgAdmin (Docker Compose)

## Lancer le lab

```bash
cd labs
docker compose up -d
```

Adminer : <http://localhost:8080> — utilisateur `apprenti`, mot de passe
`m164lab` (identifiants de lab, valables uniquement ici).

## Sessions publiées

- [`s01`](sessions/s01/)
- [`s02`](sessions/s02/)
- [`s03`](sessions/s03/)
- [`s04`](sessions/s04/)
- [`s05`](sessions/s05/)
- [`s06`](sessions/s06/)
- [`s07`](sessions/s07/)
- [`s08`](sessions/s08/)
- [`s09`](sessions/s09/)
