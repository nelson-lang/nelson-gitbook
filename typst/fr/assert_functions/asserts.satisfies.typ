#import "nelson_help.typ": *

= asserts.satisfies <assert_functions:asserts.satisfies>

Vérifie une valeur avec un prédicat personnalisé.

== Syntaxe

- #raw("asserts.satisfies(value, predicate)");
- #raw("[res, msg] = asserts.satisfies(value, predicate)");

== Argument d'entrée

/ value: Valeur passée comme unique entrée au prédicat.
/ predicate: Handle de fonction ou nom de fonction. Il doit retourner un scalaire logique.

== Argument de sortie

/ res: true si l'assertion réussit, false sinon.
/ msg: message d'échec de l'assertion, vide en cas de succès.

== Description

L'assertion réussit lorsque predicate(value) retourne le scalaire logique true.

 Les prédicats invalides ou les résultats non logiques levent immédiatement une erreur d'argument.


== Exemples

Named predicate

``````matlab
asserts.satisfies(1, 'isnumeric');
``````

Function handle predicate

``````matlab
asserts.satisfies(1, @(x) isscalar(x));
``````

Capture predicate failure

``````matlab
[res, msg] = asserts.satisfies([1 2], @(x) isscalar(x));
``````


== Voir aussi

#nlink(<assert_functions:asserts.istrue>)[asserts.istrue];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
