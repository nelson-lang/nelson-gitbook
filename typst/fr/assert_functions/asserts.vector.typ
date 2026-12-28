#import "nelson_help.typ": *

= asserts.vector <assert_functions:asserts.vector>

Vérifie qu'une valeur est un vecteur.

== Syntaxe

- #raw("asserts.vector(value)");
- #raw("[res, msg] = asserts.vector(value)");

== Argument d'entrée

/ value: Valeur à tester.

== Argument de sortie

/ res: true si l'assertion réussit, false sinon.
/ msg: message d'échec de l'assertion, vide en cas de succès.

== Description

L'assertion réussit lorsque value est un vecteur ligne ou colonne.

 Les diagnostics incluent les dimensions calculées.


== Exemples

Vector value

``````matlab
asserts.vector([1 2]);
``````

Capture a matrix value

``````matlab
[res, msg] = asserts.vector(ones(2, 2));
``````


== Voir aussi

#nlink(<assert_functions:asserts.rowVector>)[asserts.rowVector];, #nlink(<assert_functions:asserts.columnVector>)[asserts.columnVector];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
