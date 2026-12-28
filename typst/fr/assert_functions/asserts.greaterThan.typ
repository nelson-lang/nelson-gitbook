#import "nelson_help.typ": *

= asserts.greaterThan <assert_functions:asserts.greaterThan>

Vérifie que chaque valeur est strictement supérieure à une limite.

== Syntaxe

- #raw("asserts.greaterThan(value, limit)");
- #raw("[res, msg] = asserts.greaterThan(value, limit)");

== Argument d'entrée

/ value: Scalaire ou tableau réel numérique ou logique.
/ limit: Scalaire ou tableau réel numérique ou logique. L'expansion scalaire est supportée.

== Argument de sortie

/ res: true si l'assertion réussit, false sinon.
/ msg: message d'échec de l'assertion, vide en cas de succès.

== Description

L'assertion réussit lorsque value \> limit pour chaque élément comparé.

 Les tableaux doivent avoir les mêmes dimensions sauf si une entrée est scalaire.


== Exemples

Scalar expansion

``````matlab
asserts.greaterThan([2 3], 1);
``````

Capture a relation failure

``````matlab
[res, msg] = asserts.greaterThan([0 3], 1);
``````


== Voir aussi

#nlink(<assert_functions:asserts.greaterOrEqual>)[asserts.greaterOrEqual];, #nlink(<assert_functions:asserts.inRange>)[asserts.inRange];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
