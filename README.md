# Bases de données NoSQL : MongoDB et Neo4j

Travaux pratiques réalisés dans le cadre du Master 1 Fouille de données et Intelligence artificielle (Université Virtuelle du Burkina Faso, 2026).
Ils montrent comment interroger une base orientée documents (MongoDB) depuis Python, et une base orientée graphes (Neo4j) avec le langage Cypher.

## 1. MongoDB : analyse d'une base mondiale d'aéroports
📓 [`mongodb/aeroports_pymongo.ipynb`](mongodb/aeroports_pymongo.ipynb)

- Connexion à MongoDB depuis Python (`pymongo`) et mise en tableau avec `pandas`
- Filtres, projections, tris et pipelines d'agrégation (`$match`, `$group`, `$sort`)
- Contrôle qualité des données (documents sans code pays)

**Quelques résultats** (76 517 aéroports) :
- Le Burkina Faso compte **50 aéroports**, dont 47 petits aérodromes et 2 aéroports moyens (Ouagadougou, Bobo-Dioulasso). Il se classe **104e** au monde.
- Les États-Unis concentrent 40 % des aéroports de la base.
- Les 5 installations les plus hautes du monde sont dans l'Himalaya (4 héliports sur 5).

Données : jeu public [OurAirports](https://ourairports.com/data/) (fichier `airports.json` non inclus ici à cause de sa taille).

## 2. Neo4j : graphe de la musique burkinabè
🕸️ [`neo4j/01_creation_graphe.cypher`](neo4j/01_creation_graphe.cypher) · [`neo4j/02_requetes.cypher`](neo4j/02_requetes.cypher)

- Modélisation en graphe : nœuds `Artiste`, `Groupe`, `Prix` et relations `MEMBRE`, `LAUREAT`
- Requêtes Cypher : filtres, motifs de relations, agrégations (`count`, `collect`), calculs de dates (âge, durée de carrière)

**Exemples de questions résolues** : quels artistes ont remporté le Kundé d'Or ? Qui a gagné à la fois le Kundé d'Or et les Kora Awards ? Qui l'a gagné deux fois ?

## Outils
`Python` · `pymongo` · `pandas` · `MongoDB Compass` · `Neo4j Desktop` · `Cypher`

## Reproduire
1. Installer MongoDB et importer `airports.json` dans la base `td2`, collection `airports`, puis ouvrir le notebook dans Jupyter.
2. Dans Neo4j Desktop, exécuter `01_creation_graphe.cypher`, puis les requêtes de `02_requetes.cypher`.

---
Auteur : **Inoussa NABALOUM**, analyste de données en suivi-évaluation · [Portfolio](https://inoussa-nabaloum.github.io)
