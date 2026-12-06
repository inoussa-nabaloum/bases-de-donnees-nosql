// =====================================================================
// Graphe « Burkina Music » : requêtes Cypher et résultats
// Auteur : Inoussa NABALOUM
// Prérequis : avoir exécuté 01_creation_graphe.cypher dans Neo4j
// =====================================================================

// --- Vérification du chargement -------------------------------------
MATCH (n) RETURN labels(n) AS etiquette, count(*) AS nombre;
MATCH ()-[r]->() RETURN type(r) AS relation, count(*) AS nombre;

// --- b) Liste des artistes ------------------------------------------
// Résultat : 10 artistes ; Habibou Sawadogo n'a pas d'alias renseigné.
MATCH (a:Artiste)
RETURN a.alias AS alias, a.prenom AS prenom, a.nom AS nom,
       a.naissance AS naissance, a.debut AS debut_carriere
ORDER BY alias;

// --- c) Artistes lauréats du Kundé d'Or -----------------------------
// Résultat : Dez Altino (2013), Floby (2010, 2019), Imilo Lechanceux (2017),
//            Smarty (2023), Smockey (2006).
MATCH (a:Artiste)-[l:LAUREAT]->(p:Prix {nom: "Kundé d'Or"})
RETURN a.alias AS artiste, collect(l.annee) AS annees
ORDER BY artiste;

// --- d) Artistes ayant débuté avant 2004 ----------------------------
// Résultat : 7 artistes, de Basic Soul (1997) à Habibou Sawadogo (2003).
MATCH (a:Artiste)
WHERE a.debut < 2004
RETURN coalesce(a.alias, a.prenom + ' ' + a.nom) AS artiste, a.debut AS debut_carriere
ORDER BY debut_carriere;

// --- e) Artistes membres d'un groupe --------------------------------
MATCH (a:Artiste)-[:MEMBRE]->(g:Groupe)
RETURN a.alias AS artiste, collect(g.nom) AS groupes
ORDER BY artiste;

// --- f) Groupes lauréats du Kundé d'Or ------------------------------
// Résultat : Yeleen et Faso Kombat (2007).
MATCH (g:Groupe)-[l:LAUREAT]->(p:Prix {nom: "Kundé d'Or"})
RETURN g.nom AS groupe, l.annee AS annee;

// --- g) Artiste lauréat du Kundé d'Or ET des Kora Awards ------------
// Résultat : Smockey (Kundé 2006, Kora 2010).
MATCH (k:Prix {nom: "Kundé d'Or"})<-[l1:LAUREAT]-(a:Artiste)-[l2:LAUREAT]->(ka:Prix {nom: "Kora Awards"})
RETURN a.alias AS artiste, l1.annee AS annee_kunde, l2.annee AS annee_kora;

// --- h) Lauréat le plus ancien des Kundé ----------------------------
MATCH (x)-[l:LAUREAT]->(p:Prix {nom: "Kundé d'Or"})
RETURN coalesce(x.alias, x.nom) AS laureat, labels(x)[0] AS type, l.annee AS annee
ORDER BY annee ASC
LIMIT 1;

// --- i) Lauréat ayant gagné deux fois les Kundé ---------------------
// Résultat : Floby (2010 et 2019).
MATCH (x)-[l:LAUREAT]->(p:Prix {nom: "Kundé d'Or"})
WITH x, count(l) AS nb_victoires, collect(l.annee) AS annees
WHERE nb_victoires = 2
RETURN coalesce(x.alias, x.nom) AS laureat, nb_victoires, annees;

// --- j) Membres du groupe Le Gouvernement ---------------------------
MATCH (a:Artiste)-[:MEMBRE]->(g:Groupe {nom: "Le Gouvernement"})
RETURN a.alias AS artiste, a.prenom AS prenom, a.nom AS nom
ORDER BY artiste;

// --- k) Âge des artistes (date stockée en texte jj/mm/aaaa) ---------
MATCH (a:Artiste)
WITH a, split(a.naissance, '/') AS d
WITH a, date({year: toInteger(d[2]), month: toInteger(d[1]), day: toInteger(d[0])}) AS date_naissance
RETURN coalesce(a.alias, a.prenom + ' ' + a.nom) AS artiste, a.naissance AS naissance,
       duration.between(date_naissance, date()).years AS age
ORDER BY age DESC;

// --- l) Durée de carrière -------------------------------------------
MATCH (a:Artiste)
RETURN coalesce(a.alias, a.prenom + ' ' + a.nom) AS artiste, a.debut AS debut_carriere,
       date().year - a.debut AS duree_carriere_annees
ORDER BY duree_carriere_annees DESC;
