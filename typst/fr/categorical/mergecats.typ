#import "nelson_help.typ": *

= mergecats <categorical:mergecats>

Fusionner des catégories dans un tableau catégoriel.

== Syntaxe

- #raw("B = mergecats(A, oldCategories)");
- #raw("B = mergecats(A, oldCategories, newCategory)");

== Argument d'entrée

/ A: Tableau catégoriel d'entrée.
/ oldCategories: Catégories dont les éléments sont fusionnes.
/ newCategory: Nom de la catégorie fusionnée. Si omis, la première catégorie de #strong[oldCategories]; est conservée.

== Argument de sortie

/ B: Tableau catégoriel avec les codes de catégories fusionnes.

== Description

#strong[mergecats]; remplace plusieurs catégories par une seule catégorie et réaffecte tous les éléments correspondants.

 Les catégories non listées dans #strong[oldCategories]; conservent leurs valeurs et leur ordre relatif.


== Exemple

Fusionner plusieurs catégories en une catégorie.

``````matlab
A = categorical({'red','blue','green'}); B = mergecats(A, {'blue','green'}, 'other'); categories(B)
``````


== Voir aussi

#nlink(<categorical:addcats>)[addcats];, #nlink(<categorical:removecats>)[removecats];, #nlink(<categorical:renamecats>)[renamecats];, #nlink(<categorical:setcats>)[setcats];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
