#import "nelson_help.typ": *

= asserts.greaterOrEqual <assert_functions:asserts.greaterOrEqual>

Vérifie que chaque valeur est supérieure ou égale à une limite.

== Syntaxe

- #raw("asserts.greaterOrEqual(value, limit)");
- #raw("[res, msg] = asserts.greaterOrEqual(value, limit)");

== Argument d'entrée

/ value: Scalaire ou tableau réel numérique ou logique.
/ limit: Scalaire ou tableau réel numérique ou logique. L'expansion scalaire est supportée.

== Argument de sortie

/ res: true si l'assertion réussit, false sinon.
/ msg: message d'échec de l'assertion, vide en cas de succès.

== Description

L'assertion réussit lorsque value \>\= limit pour chaque élément comparé.

 Les tableaux doivent avoir les mêmes dimensions sauf si une entrée est scalaire.


== Exemples

Élément-wise comparison

``````matlab
asserts.greaterOrEqual([2 3], [2 3]);
``````

Capture a relation failure

``````matlab
[res, msg] = asserts.greaterOrEqual([0 3], 1);
``````


== Voir aussi

#nlink(<assert_functions:asserts.greaterThan>)[asserts.greaterThan];, #nlink(<assert_functions:asserts.inRange>)[asserts.inRange];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
