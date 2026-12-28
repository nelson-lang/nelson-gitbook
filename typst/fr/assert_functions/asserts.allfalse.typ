#import "nelson_help.typ": *

= asserts.allfalse <assert_functions:asserts.allfalse>

Vérifie que chaque entrée logique vaut false.

== Syntaxe

- #raw("asserts.allfalse(value)");
- #raw("[res, msg] = asserts.allfalse(value)");

== Argument d'entrée

/ value: Scalaire ou tableau logique.

== Argument de sortie

/ res: true si l'assertion réussit, false sinon.
/ msg: message d'échec de l'assertion, vide en cas de succès.

== Description

L'assertion réussit lorsque chaque entrée logique vaut false.

 Les entrées non logiques levent immédiatement une erreur d'argument.


== Exemples

All false

``````matlab
asserts.allfalse([false false]);
``````

Capture a true entry

``````matlab
[res, msg] = asserts.allfalse([false true]);
``````


== Voir aussi

#nlink(<assert_functions:asserts.alltrue>)[asserts.alltrue];, #nlink(<assert_functions:asserts.isfalse>)[asserts.isfalse];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
