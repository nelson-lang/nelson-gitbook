#import "nelson_help.typ": *

= asserts.class <assert_functions:asserts.class>

Vérifie qu'une valeur a la classe attendue.

== Syntaxe

- #raw("asserts.class(value, expectedClass)");
- #raw("[res, msg] = asserts.class(value, expectedClass)");

== Argument d'entrée

/ value: Valeur à tester.
/ expectedClass: Nom de classe attendu sous forme de vecteur de caractères ou scalaire string.

== Argument de sortie

/ res: true si l'assertion réussit, false sinon.
/ msg: message d'échec de l'assertion, vide en cas de succès.

== Description

L'assertion réussit lorsque class(value) correspond à expectedClass.

 Utiliser asserts.type pour accepter une classe parmi plusieurs classes autorisées.


== Exemples

Expected class

``````matlab
asserts.class(single(1), 'single');
``````

Capture a class failure

``````matlab
[res, msg] = asserts.class(int32(1), 'double');
``````


== Voir aussi

#nlink(<assert_functions:asserts.type>)[asserts.type];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
