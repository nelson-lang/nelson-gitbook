#import "nelson_help.typ": *

= mustBeNegative <validators:mustBeNegative>

Vérifie que la valeur est négative ou renvoie une erreur.

== Syntaxe

- #raw("mustBeNegative(var)");
- #raw("mustBeNegative(var, argPosition)");
- #raw("C++: void mustBeNegative(const ArrayOfVector& args, int argPosition)");

== Argument d'entrée

/ var: une variable : tous les types et classes pris en charge qui implémentent isnumeric, islogical, all, isreal et la méthode lt (\<).
/ argPosition: un entier positif : position de l'argument d'entrée.

== Description

#strong[mustBeNegative]; vérifie que la valeur est négative ou renvoie une erreur.

 La valeur est comparée à 0 par l'opérateur #strong[\<]; (#strong[lt];) : tout type qui l'implémente est accepté (char, duration, ...), sans restriction numérique, logique ou réelle. Ajoutez #strong[mustBeNumericOrLogical]; et #strong[mustBeReal]; pour en garder une. Les valeurs vides sont acceptées.


== Exemple

``````matlab
mustBeNegative(-1)
mustBeNegative(1)
``````


== Voir aussi

#nlink(<validators:mustBePositive>)[mustBePositive];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
  [2.0.0], [tout type qui implémente la comparaison est accepté.],
)

// Auteur: Allan CORNET
