#import "nelson_help.typ": *

= asserts.rows <assert_functions:asserts.rows>

Vérifie le nombre de lignes.

== Syntaxe

- #raw("asserts.rows(value, n)");
- #raw("[res, msg] = asserts.rows(value, n)");

== Argument d'entrée

/ value: Valeur à tester.
/ n: Nombre de lignes attendu, scalaire entier fini non négatif.

== Argument de sortie

/ res: true si l'assertion réussit, false sinon.
/ msg: message d'échec de l'assertion, vide en cas de succès.

== Description

L'assertion réussit lorsque size(value, 1) est égal à n.

 Un n invalide lève immédiatement une erreur d'argument.


== Exemples

Two rows

``````matlab
asserts.rows(ones(2, 3), 2);
``````

Capture a row-count failure

``````matlab
[res, msg] = asserts.rows(ones(2, 3), 3);
``````


== Voir aussi

#nlink(<assert_functions:asserts.columns>)[asserts.columns];, #nlink(<assert_functions:asserts.size>)[asserts.size];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
