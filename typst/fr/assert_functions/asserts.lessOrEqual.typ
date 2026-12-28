#import "nelson_help.typ": *

= asserts.lessOrEqual <assert_functions:asserts.lessOrEqual>

Vérifie que chaque valeur est inférieure ou égale à une limite.

== Syntaxe

- #raw("asserts.lessOrEqual(value, limit)");
- #raw("[res, msg] = asserts.lessOrEqual(value, limit)");

== Argument d'entrée

/ value: Scalaire ou tableau réel numérique ou logique.
/ limit: Scalaire ou tableau réel numérique ou logique. L'expansion scalaire est supportée.

== Argument de sortie

/ res: true si l'assertion réussit, false sinon.
/ msg: message d'échec de l'assertion, vide en cas de succès.

== Description

L'assertion réussit lorsque value \<\= limit pour chaque élément comparé.

 Les tableaux doivent avoir les mêmes dimensions sauf si une entrée est scalaire.


== Exemples

Élément-wise comparison

``````matlab
asserts.lessOrEqual([1 2], [1 2]);
``````

Capture a relation failure

``````matlab
[res, msg] = asserts.lessOrEqual([1 4], 3);
``````


== Voir aussi

#nlink(<assert_functions:asserts.lessThan>)[asserts.lessThan];, #nlink(<assert_functions:asserts.inRange>)[asserts.inRange];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
