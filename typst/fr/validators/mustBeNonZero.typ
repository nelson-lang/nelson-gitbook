#import "nelson_help.typ": *

= mustBeNonZero <validators:mustBeNonZero>

Vérifie que la valeur n'est pas zéro.

== Syntaxe

- #raw("mustBeNonZero(var)");
- #raw("mustBeNonZero(var, argPosition)");
- #raw("mustBeNonzero(var)");
- #raw("mustBeNonzero(var, argPosition)");
- #raw("C++: void mustBeNonZero(const ArrayOfVector& args, int argPosition)");

== Argument d'entrée

/ var: une variable : tous les types et classes pris en charge qui implémentent eq, isnumeric et islogical.
/ argPosition: un entier positif : position de l'argument d'entrée.

== Description

#strong[mustBeNonZero]; vérifie que la valeur n'est pas zéro ou renvoie une erreur.

 #strong[mustBeNonzero]; est une autre écriture de #strong[mustBeNonZero]; : les deux noms appellent la même fonction et provoquent la même erreur.

 La valeur est comparée à 0 par #strong[\=\=]; : tout type qui l'implémente est accepté (char, duration, ...).


== Exemple

``````matlab
mustBeNonZero(1)
mustBeNonZero([])
mustBeNonZero(NaN)
mustBeNonZero(0)

``````


== Voir aussi

#nlink(<types:isempty>)[isempty];, #nlink(<operators:eq>)[eq];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
  [2.0.0], [ajout de l'écriture mustBeNonzero en minuscules],
  [2.0.0], [tout type qui implémente \=\= est accepté.],
)

// Auteur: Allan CORNET
