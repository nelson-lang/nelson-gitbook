#import "nelson_help.typ": *

= asserts.matchesAny <assert_functions:asserts.matchesAny>

Vérifie qu'un texte correspond à au moins une expression régulière.

== Syntaxe

- #raw("asserts.matchesAny(text, patterns)");
- #raw("[res, msg] = asserts.matchesAny(text, patterns)");

== Argument d'entrée

/ text: Vecteur de caractères ou scalaire string à tester.
/ patterns: Motifs d'expressions régulières. Au moins un motif doit correspondre.

== Argument de sortie

/ res: true si l'assertion réussit, false sinon.
/ msg: message d'échec de l'assertion, vide en cas de succès.

== Description

L'assertion réussit lorsqu'au moins une expression régulière correspond à text.

 Les expressions régulières invalides levent immédiatement une erreur d'argument.


== Exemples

One expression matches

``````matlab
asserts.matchesAny('abc123', {'^xyz', '[0-9]+$'});
``````

Capture missing matches

``````matlab
[res, msg] = asserts.matchesAny('abc123', {'^xyz', 'zzz'});
``````


== Voir aussi

#nlink(<assert_functions:asserts.matchesAll>)[asserts.matchesAll];, #nlink(<assert_functions:asserts.match>)[asserts.match];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
