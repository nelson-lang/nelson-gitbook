#import "nelson_help.typ": *

= renamecats <categorical:renamecats>

Renommer les catégories d'un tableau catégoriel.

== Syntaxe

- #raw("B = renamecats(A, newNames)");
- #raw("B = renamecats(A, oldNames, newNames)");

== Argument d'entrée

/ A: Tableau catégoriel d'entrée.
/ oldNames: Noms de catégories existantes a renommer.
/ newNames: Nouveaux noms. Avec deux entrées, il faut fournir un nom pour chaque catégorie.

== Argument de sortie

/ B: Tableau catégoriel dont les noms de catégories ont été modifiés sans changer les codes.

== Description

#strong[renamecats]; modifie les libellés de catégories tout en conservant les éléments dans leurs catégories.

 Les nouveaux noms doivent être validés et uniques après l'opération.


== Exemples

Renommer une catégorie.

``````matlab
A = categorical({'red','blue'}); B = renamecats(A, 'red', 'rouge'); categories(B)
``````

Renommer toutes les catégories.

``````matlab
A = categorical({'red','blue'}); B = renamecats(A, {'bleu','rouge'}); categories(B)
``````


== Voir aussi

#nlink(<categorical:categories>)[categories];, #nlink(<categorical:reordercats>)[reordercats];, #nlink(<categorical:mergecats>)[mergecats];, #nlink(<categorical:setcats>)[setcats];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
