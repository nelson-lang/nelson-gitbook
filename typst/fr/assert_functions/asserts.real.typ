#import "nelson_help.typ": *

= asserts.real <assert_functions:asserts.real>

Vérifie qu'une valeur est réelle.

== Syntaxe

- #raw("asserts.real(value)");
- #raw("[res, msg] = asserts.real(value)");

== Argument d'entrée

/ value: Valeur à tester.

== Argument de sortie

/ res: true si l'assertion réussit, false sinon.
/ msg: message d'échec de l'assertion, vide en cas de succès.

== Description

L'assertion réussit lorsque value n'a pas de partie complexe.

 Les diagnostics incluent la classe et les dimensions calculées.


== Exemples

Real value

``````matlab
asserts.real([1 2]);
``````

Capture a complex value

``````matlab
[res, msg] = asserts.real(1 + i);
``````


== Voir aussi

#nlink(<assert_functions:asserts.finite>)[asserts.finite];, #nlink(<assert_functions:asserts.nonNan>)[asserts.nonNan];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
