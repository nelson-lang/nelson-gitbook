#import "nelson_help.typ": *

= asserts.match <assert_functions:asserts.match>

Vérifie qu'un texte correspond à une expression régulière.

== Syntaxe

- #raw("asserts.match(text, pattern)");
- #raw("[res, msg] = asserts.match(text, pattern)");

== Argument d'entrée

/ text: Vecteur de caractères ou scalaire string à tester.
/ pattern: Motif d'expression régulière.

== Argument de sortie

/ res: true si l'assertion réussit, false sinon.
/ msg: message d'échec de l'assertion, vide en cas de succès.

== Description

L'assertion réussit lorsque pattern correspond à text.

 Les expressions régulières invalides levent immédiatement une erreur d'argument.


== Exemples

Regular expression match

``````matlab
asserts.match('abc123', '^abc[0-9]+$');
``````

Capture a missing match

``````matlab
[res, msg] = asserts.match('abc', '[0-9]+');
``````


== Voir aussi

#nlink(<assert_functions:asserts.matchesAll>)[asserts.matchesAll];, #nlink(<assert_functions:asserts.matchesAny>)[asserts.matchesAny];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
