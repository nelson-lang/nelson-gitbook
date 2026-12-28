#import "nelson_help.typ": *

= asserts.matrix <assert_functions:asserts.matrix>

Vérifie qu'une valeur est bidimensionnelle.

== Syntaxe

- #raw("asserts.matrix(value)");
- #raw("[res, msg] = asserts.matrix(value)");

== Argument d'entrée

/ value: Valeur à tester.

== Argument de sortie

/ res: true si l'assertion réussit, false sinon.
/ msg: message d'échec de l'assertion, vide en cas de succès.

== Description

L'assertion réussit lorsque value est un tableau bidimensionnel.

 Utiliser asserts.squareMatrix pour les contrôles de matrice carrée.


== Exemples

Matrix value

``````matlab
asserts.matrix(ones(2, 2));
``````

Capture a non-matrix value

``````matlab
[res, msg] = asserts.matrix(ones(2, 2, 2));
``````


== Voir aussi

#nlink(<assert_functions:asserts.squareMatrix>)[asserts.squareMatrix];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
