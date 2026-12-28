#import "nelson_help.typ": *

= addcats <categorical:addcats>

Ajouter des catégories a un tableau catégoriel.

== Syntaxe

- #raw("B = addcats(A, names)");
- #raw("B = addcats(A, names, 'Before', anchor)");
- #raw("B = addcats(A, names, 'After', anchor)");

== Argument d'entrée

/ A: Tableau catégoriel d'entrée.
/ names: Nom ou liste de noms de catégories à ajouter. Les noms déjà présents sont ignorés.
/ anchor: Catégorie existante utilisée comme point d'insertion avec #strong[Before]; ou #strong[After];.

== Argument de sortie

/ B: Tableau catégoriel avec les mêmes valeurs que #strong[A]; et une liste de catégories mise à jour.

== Description

#strong[addcats]; ajoute des catégories sans modifier les éléments stockés.

 Pour un tableau catégoriel ordinal, la position doit être précisée car l'ordre des catégories définit les comparaisons.


== Exemples

Ajouter une catégorie à la fin.

``````matlab
A = categorical({'red','blue'}); B = addcats(A, 'green'); categories(B)
``````

Insérer une catégorie avant une catégorie existante.

``````matlab
A = categorical({'low','high'}, {'low','high'}, 'Ordinal', true); B = addcats(A, 'mid', 'Before', 'high'); categories(B)
``````


== Voir aussi

#nlink(<categorical:categorical>)[categorical];, #nlink(<categorical:categories>)[categories];, #nlink(<categorical:removecats>)[removecats];, #nlink(<categorical:mergecats>)[mergecats];, #nlink(<categorical:reordercats>)[reordercats];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
