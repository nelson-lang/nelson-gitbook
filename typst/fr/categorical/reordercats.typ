#import "nelson_help.typ": *

= reordercats <categorical:reordercats>

Reordonner les catégories d'un tableau catégoriel.

== Syntaxe

- #raw("B = reordercats(A)");
- #raw("B = reordercats(A, newOrder)");

== Argument d'entrée

/ A: Tableau catégoriel d'entrée.
/ newOrder: Nouvel ordre des catégories, spécifié par noms ou par positions numériques.

== Argument de sortie

/ B: Tableau catégoriel avec les mêmes valeurs affichées que #strong[A]; et une liste de catégories réordonnée.

== Description

#strong[reordercats]; modifie l'ordre des catégories. Si #strong[newOrder]; est omis, les catégories sont triées par nom.

 Pour les tableaux ordinaux, le nouvel ordre modifie les comparaisons et l'ordre de tri.


== Exemples

Spécifier un nouvel ordre.

``````matlab
A = categorical({'red','blue'}, {'red','blue'}); B = reordercats(A, {'blue','red'}); categories(B)
``````

Trier les catégories par nom.

``````matlab
A = categorical({'plane','car','train'}); B = reordercats(A); categories(B)
``````


== Voir aussi

#nlink(<categorical:categories>)[categories];, #nlink(<categorical:renamecats>)[renamecats];, #nlink(<categorical:isordinal>)[isordinal];, #nlink(<data_analysis:sort>)[sort];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
