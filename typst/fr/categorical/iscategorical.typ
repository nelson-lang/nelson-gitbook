#import "nelson_help.typ": *

= iscategorical <categorical:iscategorical>

Déterminer si un tableau est catégoriel.

== Syntaxe

- #raw("tf = iscategorical(A)");

== Argument d'entrée

/ A: Valeur d'entrée.

== Argument de sortie

/ tf: Scalaire logique qui vaut #strong[true]; lorsque #strong[A]; est un tableau catégoriel.

== Description

#strong[iscategorical]; vérifie le type de stockage de son entrée sans la modifier.


== Exemple

Tester un tableau catégoriel.

``````matlab
A = categorical({'red','blue'}); tf = iscategorical(A)
``````


== Voir aussi

#nlink(<categorical:categorical>)[categorical];, #nlink(<categorical:isordinal>)[isordinal];, #nlink(<categorical:isprotected>)[isprotected];, #nlink(<categorical:isundefined>)[isundefined];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
