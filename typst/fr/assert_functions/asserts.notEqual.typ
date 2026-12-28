#import "nelson_help.typ": *

= asserts.notEqual <assert_functions:asserts.notEqual>

Vérifie que deux valeurs ne sont pas égales.

== Syntaxe

- #raw("asserts.notEqual(computed, expected)");
- #raw("[res, msg] = asserts.notEqual(computed, expected)");

== Argument d'entrée

/ computed: Valeur calculée.
/ expected: Valeur qui ne doit pas être égale à computed.

== Argument de sortie

/ res: true si l'assertion réussit, false sinon.
/ msg: message d'échec de l'assertion, vide en cas de succès.

== Description

L'assertion réussit lorsque asserts.isequal échouerait.

 Elle sert aux contrôles négatifs d'égalité dans les tests.


== Exemples

Different values

``````matlab
asserts.notEqual(1, 2);
``````

Capture an equality failure

``````matlab
[res, msg] = asserts.notEqual(1, 1);
``````


== Voir aussi

#nlink(<assert_functions:asserts.isequal>)[asserts.isequal];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
