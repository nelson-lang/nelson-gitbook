#import "nelson_help.typ": *

= asserts.squareMatrix <assert_functions:asserts.squareMatrix>

Vérifie qu'une valeur est une matrice carrée.

== Syntaxe

- #raw("asserts.squareMatrix(value)");
- #raw("[res, msg] = asserts.squareMatrix(value)");

== Argument d'entrée

/ value: Valeur à tester.

== Argument de sortie

/ res: true si l'assertion réussit, false sinon.
/ msg: message d'échec de l'assertion, vide en cas de succès.

== Description

L'assertion réussit lorsque value a deux dimensions matricielles égales.

 Les diagnostics indiquent la classe et les dimensions calculées.


== Exemples

Square matrix

``````matlab
asserts.squareMatrix(ones(2, 2));
``````

Capture a shape failure

``````matlab
[res, msg] = asserts.squareMatrix(ones(2, 3));
``````


== Voir aussi

#nlink(<assert_functions:asserts.matrix>)[asserts.matrix];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
