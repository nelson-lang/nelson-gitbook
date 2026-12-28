#import "nelson_help.typ": *

= asserts.columns <assert_functions:asserts.columns>

Vérifie le nombre de colonnes.

== Syntaxe

- #raw("asserts.columns(value, n)");
- #raw("[res, msg] = asserts.columns(value, n)");

== Argument d'entrée

/ value: Valeur à tester.
/ n: Nombre de colonnes attendu, scalaire entier fini non négatif.

== Argument de sortie

/ res: true si l'assertion réussit, false sinon.
/ msg: message d'échec de l'assertion, vide en cas de succès.

== Description

L'assertion réussit lorsque size(value, 2) est égal à n.

 Un n invalide lève immédiatement une erreur d'argument.


== Exemples

Three columns

``````matlab
asserts.columns(ones(2, 3), 3);
``````

Capture a column-count failure

``````matlab
[res, msg] = asserts.columns(ones(2, 3), 2);
``````


== Voir aussi

#nlink(<assert_functions:asserts.rows>)[asserts.rows];, #nlink(<assert_functions:asserts.size>)[asserts.size];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
