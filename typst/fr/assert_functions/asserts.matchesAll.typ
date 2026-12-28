#import "nelson_help.typ": *

= asserts.matchesAll <assert_functions:asserts.matchesAll>

Vérifie qu'un texte correspond à toutes les expressions régulières.

== Syntaxe

- #raw("asserts.matchesAll(text, patterns)");
- #raw("[res, msg] = asserts.matchesAll(text, patterns)");

== Argument d'entrée

/ text: Vecteur de caractères ou scalaire string à tester.
/ patterns: Motifs d'expressions régulières. Chaque motif doit correspondre.

== Argument de sortie

/ res: true si l'assertion réussit, false sinon.
/ msg: message d'échec de l'assertion, vide en cas de succès.

== Description

L'assertion réussit lorsque chaque expression régulière correspond à text.

 Les expressions régulières invalides levent immédiatement une erreur d'argument.


== Exemples

All expressions match

``````matlab
asserts.matchesAll('abc123', {'^abc', '[0-9]+$'});
``````

Capture a missing match

``````matlab
[res, msg] = asserts.matchesAll('abc123', {'^abc', '^xyz'});
``````


== Voir aussi

#nlink(<assert_functions:asserts.matchesAny>)[asserts.matchesAny];, #nlink(<assert_functions:asserts.match>)[asserts.match];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
