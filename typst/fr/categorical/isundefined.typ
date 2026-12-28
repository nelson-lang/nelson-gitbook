#import "nelson_help.typ": *

= isundefined <categorical:isundefined>

Trouver les éléments catégoriels non définis.

== Syntaxe

- #raw("tf = isundefined(A)");

== Argument d'entrée

/ A: Tableau d'entrée.

== Argument de sortie

/ tf: Tableau logique de même taille que #strong[A];.

== Description

#strong[isundefined]; retourne #strong[true]; pour les éléments catégoriels qui n'appartiennent à aucune catégorie.

 Pour une entrée non catégorielle, le résultat est un tableau logique de valeurs #strong[false];.


== Exemple

Localiser les valeurs catégorielles non définies.

``````matlab
A = categorical({'red','','blue'}); tf = isundefined(A)
``````


== Voir aussi

#nlink(<categorical:categorical>)[categorical];, #nlink(<categorical:categories>)[categories];, #nlink(<categorical:setcats>)[setcats];, #nlink(<categorical:countcats>)[countcats];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
