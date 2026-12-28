#import "nelson_help.typ": *

= mustBeInteger <validators:mustBeInteger>

Vérifie que la valeur est entière ou renvoie une erreur.

== Syntaxe

- #raw("mustBeInteger(var)");
- #raw("mustBeInteger(var, argPosition)");
- #raw("C++: void mustBeInteger(const ArrayOfVector& args, int argPosition)");

== Argument d'entrée

/ var: une variable : tous les types et classes pris en charge qui implémentent isnumeric, islogical, all, isreal, eq et floor.
/ argPosition: un entier positif : position de l'argument d'entrée.

== Description

#strong[mustBeInteger]; vérifie que la valeur est entière ou renvoie une erreur.

 Le contrôle utilisé #strong[isfinite];, #strong[floor]; et #strong[\=\=]; : tout type qui les implémente est accepté (char, duration, ...), sans restriction numérique, logique ou réelle. Les valeurs vides sont acceptées.


== Exemple

``````matlab
mustBeInteger(-1)
mustBeInteger(Inf)
``````


== Voir aussi

#nlink(<validators:mustBeNumeric>)[mustBeNumeric];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
  [2.0.0], [tout type qui implémente isfinite, floor et \=\= est accepté.],
)

// Auteur: Allan CORNET
