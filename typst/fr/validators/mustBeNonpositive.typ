#import "nelson_help.typ": *

= mustBeNonpositive <validators:mustBeNonpositive>

Vérifie que la valeur est non positive ou renvoie une erreur.

== Syntaxe

- #raw("mustBeNonpositive(var)");
- #raw("mustBeNonpositive(var, argPosition)");
- #raw("C++: void mustBeNonpositive(const ArrayOfVector& args, int argPosition)");

== Argument d'entrée

/ var: une variable : tous les types et classes pris en charge qui implémentent isnumeric, islogical, all, isreal et la méthode le (\<\=).
/ argPosition: un entier positif : position de l'argument d'entrée.

== Description

#strong[mustBeNonpositive]; vérifie que la valeur est non positive ou renvoie une erreur.

 La valeur est comparée à 0 par l'opérateur #strong[\<\=]; (#strong[le];) : tout type qui l'implémente est accepté (char, duration, ...), sans restriction numérique, logique ou réelle. Ajoutez #strong[mustBeNumericOrLogical]; et #strong[mustBeReal]; pour en garder une. Les valeurs vides sont acceptées.


== Exemple

``````matlab
mustBeNonpositive(-1)
mustBeNonpositive(1)
``````


== Voir aussi

#nlink(<validators:mustBeNonnegative>)[mustBeNonnegative];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
  [2.0.0], [tout type qui implémente la comparaison est accepté.],
)

// Auteur: Allan CORNET
