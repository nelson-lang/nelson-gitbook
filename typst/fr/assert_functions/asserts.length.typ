#import "nelson_help.typ": *

= asserts.length <assert_functions:asserts.length>

Vérifie la longueur d'une valeur.

== Syntaxe

- #raw("asserts.length(value, n)");
- #raw("[res, msg] = asserts.length(value, n)");

== Argument d'entrée

/ value: Valeur à tester.
/ n: Longueur attendue, scalaire entier fini non négatif.

== Argument de sortie

/ res: true si l'assertion réussit, false sinon.
/ msg: message d'échec de l'assertion, vide en cas de succès.

== Description

L'assertion réussit lorsque la plus grande dimension de value est égale à n.

 Un n invalide lève immédiatement une erreur d'argument.


== Exemples

Length three

``````matlab
asserts.length(ones(2, 3), 3);
``````

Capture a length failure

``````matlab
[res, msg] = asserts.length(ones(2, 3), 2);
``````


== Voir aussi

#nlink(<assert_functions:asserts.numel>)[asserts.numel];, #nlink(<assert_functions:asserts.size>)[asserts.size];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
