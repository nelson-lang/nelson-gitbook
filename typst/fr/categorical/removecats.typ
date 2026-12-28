#import "nelson_help.typ": *

= removecats <categorical:removecats>

Supprimer des catégories d'un tableau catégoriel.

== Syntaxe

- #raw("B = removecats(A)");
- #raw("B = removecats(A, oldCategories)");

== Argument d'entrée

/ A: Tableau catégoriel d'entrée.
/ oldCategories: Catégories à supprimer. Si omis, les catégories inutilisées sont supprimées.

== Argument de sortie

/ B: Tableau catégoriel avec une liste de catégories réduite.

== Description

#strong[removecats]; supprime des catégories de la liste des catégories.

 Les éléments appartenant a des catégories supprimées deviennent non définis.


== Exemples

Supprimer une catégorie inutilisée.

``````matlab
A = categorical({'red','blue'}, {'red','blue','green'}); B = removecats(A, 'green'); categories(B)
``````

Supprimer une catégorie utilisée et créer des éléments non définis.

``````matlab
A = categorical({'red','blue','green'}); B = removecats(A, 'green'); isundefined(B)
``````


== Voir aussi

#nlink(<categorical:addcats>)[addcats];, #nlink(<categorical:setcats>)[setcats];, #nlink(<categorical:mergecats>)[mergecats];, #nlink(<categorical:isundefined>)[isundefined];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
