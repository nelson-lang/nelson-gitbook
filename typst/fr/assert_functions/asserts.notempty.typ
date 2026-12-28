#import "nelson_help.typ": *

= asserts.notempty <assert_functions:asserts.notempty>

Vérifie qu'une valeur n'est pas vide.

== Syntaxe

- #raw("asserts.notempty(value)");
- #raw("[res, msg] = asserts.notempty(value)");

== Argument d'entrée

/ value: Valeur à tester.

== Argument de sortie

/ res: true si l'assertion réussit, false sinon.
/ msg: message d'échec de l'assertion, vide en cas de succès.

== Description

L'assertion réussit lorsque value a au moins un élément.

 Utiliser asserts.empty pour l'assertion inverse.


== Exemples

Non-empty value

``````matlab
asserts.notempty(1);
``````

Capture an empty value

``````matlab
[res, msg] = asserts.notempty([]);
``````


== Voir aussi

#nlink(<assert_functions:asserts.empty>)[asserts.empty];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
