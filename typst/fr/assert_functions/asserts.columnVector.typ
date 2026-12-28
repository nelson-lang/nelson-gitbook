#import "nelson_help.typ": *

= asserts.columnVector <assert_functions:asserts.columnVector>

Vérifie qu'une valeur est un vecteur colonne.

== Syntaxe

- #raw("asserts.columnVector(value)");
- #raw("[res, msg] = asserts.columnVector(value)");

== Argument d'entrée

/ value: Valeur à tester.

== Argument de sortie

/ res: true si l'assertion réussit, false sinon.
/ msg: message d'échec de l'assertion, vide en cas de succès.

== Description

L'assertion réussit lorsque value a la forme d'un vecteur colonne.

 Les diagnostics indiquent la classe et les dimensions calculées.


== Exemples

Column vector

``````matlab
asserts.columnVector([1; 2]);
``````

Capture a shape failure

``````matlab
[res, msg] = asserts.columnVector([1 2]);
``````


== Voir aussi

#nlink(<assert_functions:asserts.rowVector>)[asserts.rowVector];, #nlink(<assert_functions:asserts.vector>)[asserts.vector];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
