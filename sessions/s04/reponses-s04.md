# m164 — Session 04 : mes réponses

> À compléter pendant la session, dans mon dossier `notes-m164` (hors du dépôt
> du cours).

## Exercice 1 — Une relation 1—1 à la loupe

1. FK, écrite `table.colonne → table.colonne` :
2. Étiquette contre `membre` ; un membre est lié à … dossier(s) RH :
3. Étiquette contre `dossier_rh` ; un dossier RH est lié à … membre(s) :
4. Mot qui distingue la FK, et ce qu'il change :
5. Données sensibles, deux raisons :

## Exercice 2 — Lire une table d'association

1.
2.
3.
4.
5.
6. Une ligne de `participation` est liée à combien de membres ? à combien de projets ? (symboles contre `participation`) :
   Un membre est lié à combien de lignes de `participation`, au minimum et au maximum ? (symbole contre `membre`) :
   Dans quelle table se trouvent les deux FK ? :

## Exercice 3 — Inventaire et clés étrangères

a. Tables et clés primaires :

b. Clés étrangères (`table.colonne → table.colonne`) :

c. Tables les plus référencées :

d. Table avec le plus de FK / tables sans FK :

## Exercice 4 — Qualifier et traverser

a. Classement des FK (numéros de l'exercice 3) : 1—1 : … · 1—m : … · récursive : … · m—m : …

Nombre de relations de chaque type : 1—1 : … · 1—m : … · récursive : … · m—m : … (total des FK : …)

FK qui portent un `c` (peuvent être vides) :

b. Chemins :
1.
2.
3.
4.
5.

## Exercice 5 — Faire grandir le modèle

a. Type de relation, tables à ajouter :

b. Type de relation, pourquoi plus subtil :

c. (bonus) Colonne devenue inadaptée, remplacement :

## Pour aller plus loin (optionnel)

## Exercice 6 — Du texte au schéma : la médiathèque

a. Tables, clés primaires, clés étrangères (`table.colonne → table.colonne`), FK qui peuvent être vides :

b. Classement : 1—1 : … · 1—m : … · récursive : … · m—m : …

c. Schéma (sur papier, ou à décrire ici) :

d. Pourquoi `emprunt` a son propre `id` :

e. Chemins :
1.
2.

f. Lecteur sans carte ? Carte sans lecteur ? Symboles :

## Exercice 7 — Ce que le modèle ne garantit pas

a. R1 (tâche, story, projet, membre) :

b. R2 (ligne de `sprint_story`) :

c. R3 (boucle de tâches) :

d. Pourquoi les clés étrangères laissent passer ; un `CHECK` suffirait-il ?

e. Contrôle de R2, étape par étape :

f. Ma règle du métier, et une ligne qui la viole :
