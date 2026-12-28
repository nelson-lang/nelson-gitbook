#import "nelson_help.typ": *

= asserts.ndims <assert_functions:asserts.ndims>

Vérifie le nombre de dimensions.

== Syntaxe

- #raw("asserts.ndims(value, n)");
- #raw("[res, msg] = asserts.ndims(value, n)");

== Argument d'entrée

/ value: Valeur à tester.
/ n: Nombre de dimensions attendu, scalaire entier fini non négatif.

== Argument de sortie

/ res: true si l'assertion réussit, false sinon.
/ msg: message d'échec de l'assertion, vide en cas de succès.

== Description

L'assertion réussit lorsque ndims(value) est égal à n.

 Un n invalide lève immédiatement une erreur d'argument.


== Exemples

Two dimensions

``````matlab
asserts.ndims(ones(2, 3), 2);
``````

Capture a dimension failure

``````matlab
[res, msg] = asserts.ndims(ones(2, 3, 2), 2);
``````


== Voir aussi

#nlink(<assert_functions:asserts.size>)[asserts.size];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
