#import "nelson_help.typ": *

= asserts.empty <assert_functions:asserts.empty>

Vérifie qu'une valeur est vide.

== Syntaxe

- #raw("asserts.empty(value)");
- #raw("[res, msg] = asserts.empty(value)");

== Argument d'entrée

/ value: Valeur à tester.

== Argument de sortie

/ res: true si l'assertion réussit, false sinon.
/ msg: message d'échec de l'assertion, vide en cas de succès.

== Description

L'assertion réussit lorsque value n'a aucun élément.

 Les diagnostics incluent les dimensions calculées.


== Exemples

Empty value

``````matlab
asserts.empty([]);
``````

Capture a non-empty value

``````matlab
[res, msg] = asserts.empty(1);
``````


== Voir aussi

#nlink(<assert_functions:asserts.notempty>)[asserts.notempty];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
