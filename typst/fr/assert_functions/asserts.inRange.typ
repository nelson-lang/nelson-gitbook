#import "nelson_help.typ": *

= asserts.inRange <assert_functions:asserts.inRange>

Vérifie que chaque valeur est dans un intervalle inclusif.

== Syntaxe

- #raw("asserts.inRange(value, minValue, maxValue)");
- #raw("[res, msg] = asserts.inRange(value, minValue, maxValue)");

== Argument d'entrée

/ value: Scalaire ou tableau réel numérique ou logique.
/ minValue: Borne inférieure inclusive. L'expansion scalaire est supportée.
/ maxValue: Borne supérieure inclusive. L'expansion scalaire est supportée.

== Argument de sortie

/ res: true si l'assertion réussit, false sinon.
/ msg: message d'échec de l'assertion, vide en cas de succès.

== Description

L'assertion réussit lorsque minValue \<\= value \<\= maxValue pour chaque élément comparé.

 Les bornes peuvent être scalaires ou des tableaux de dimensions compatibles avec value.


== Exemples

Inclusive range

``````matlab
asserts.inRange([1 2], 0, 3);
``````

Capture an out-of-range value

``````matlab
[res, msg] = asserts.inRange([1 4], 0, 3);
``````


== Voir aussi

#nlink(<assert_functions:asserts.greaterOrEqual>)[asserts.greaterOrEqual];, #nlink(<assert_functions:asserts.lessOrEqual>)[asserts.lessOrEqual];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
