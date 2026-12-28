#import "nelson_help.typ": *

= asserts.alltrue <assert_functions:asserts.alltrue>

Vérifie que chaque entrée logique vaut true.

== Syntaxe

- #raw("asserts.alltrue(value)");
- #raw("[res, msg] = asserts.alltrue(value)");

== Argument d'entrée

/ value: Scalaire ou tableau logique.

== Argument de sortie

/ res: true si l'assertion réussit, false sinon.
/ msg: message d'échec de l'assertion, vide en cas de succès.

== Description

L'assertion réussit lorsque chaque entrée logique vaut true.

 Les entrées non logiques levent immédiatement une erreur d'argument.


== Exemples

All true

``````matlab
asserts.alltrue([true true]);
``````

Capture a false entry

``````matlab
[res, msg] = asserts.alltrue([true false]);
``````


== Voir aussi

#nlink(<assert_functions:asserts.allfalse>)[asserts.allfalse];, #nlink(<assert_functions:asserts.istrue>)[asserts.istrue];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
