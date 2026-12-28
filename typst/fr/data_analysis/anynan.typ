#import "nelson_help.typ": *

= anynan <data_analysis:anynan>

Teste si un tableau contient des valeurs NaN.

== Syntaxe

- #raw("tf = anynan(A)");

== Argument d'entrée

/ A: un tableau numérique, char ou logique.

== Argument de sortie

/ tf: un scalaire logique : #strong[true]; si #strong[A]; contient au moins un #strong[NaN];.

== Description

#strong[tf \= anynan(A)]; renvoie #strong[true]; si au moins un élément de #strong[A]; vaut #strong[NaN];, y compris les valeurs complexes avec une partie #strong[NaN];. Les tableaux entiers, char et logiques ne contiennent jamais de #strong[NaN];.


== Exemple

``````matlab
anynan([1 NaN 3])
anynan(int8([1 2]))
``````


== Voir aussi

#nlink(<data_analysis:anymissing>)[anymissing];, #nlink(<elementary_functions:7_indexing_dimensions.isnan>)[isnan];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
