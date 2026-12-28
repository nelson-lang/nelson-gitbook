#import "nelson_help.typ": *

= mustBeNonnegative <validators:mustBeNonnegative>

Vérifie qu'une valeur est non négative, sinon émet une erreur.

== Syntaxe

- #raw("mustBeNonnegative(var)");
- #raw("mustBeNonnegative(var, argPosition)");
- #raw("C++: void mustBeNonnegative(const ArrayOfVector& args, int argPosition)");

== Argument d'entrée

/ var: une variable : tous les types et classes pris en charge qui implémentent isnumeric, islogical, all, isreal et la méthode ge (\>\=).
/ argPosition: un entier positif : position de l'argument d'entrée.

== Description

#strong[mustBeNonnegative]; vérifie que la valeur est non négative ou renvoie une erreur.

 La valeur est comparée à 0 par l'opérateur #strong[\>\=]; (#strong[ge];) : tout type qui l'implémente est accepté (char, duration, ...), sans restriction numérique, logique ou réelle. Ajoutez #strong[mustBeNumericOrLogical]; et #strong[mustBeReal]; pour en garder une. Les valeurs vides sont acceptées.


== Exemple

``````matlab
mustBeNonnegative(1)
mustBeNonnegative(-1)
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
