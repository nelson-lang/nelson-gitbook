#import "nelson_help.typ": *

= asserts.numel <assert_functions:asserts.numel>

Vérifie le nombre d'éléments d'une valeur.

== Syntaxe

- #raw("asserts.numel(value, n)");
- #raw("[res, msg] = asserts.numel(value, n)");

== Argument d'entrée

/ value: valeur à tester.
/ n: nombre d'éléments attendu.

== Argument de sortie

/ res: true si la valeur contient n éléments.
/ msg: message d'échec de l'assertion.

== Description

#strong[asserts.numel]; vérifie le nombre d'éléments.


== Fonction(s) utilisée(s)

numel

== Exemple

Vérifier le nombre d'éléments :

``````matlab
asserts.numel(ones(2, 3), 6);
``````


== Voir aussi

#nlink(<assert_functions:asserts.size>)[asserts.size];, #nlink(<assert_functions:asserts.sameSize>)[asserts.sameSize];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
