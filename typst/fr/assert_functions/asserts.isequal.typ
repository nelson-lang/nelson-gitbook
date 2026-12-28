#import "nelson_help.typ": *

= asserts.isequal <assert_functions:asserts.isequal>

Vérifie que les valeurs calculée et attendue sont égales.

== Syntaxe

- #raw("asserts.isequal(computed, expected)");
- #raw("asserts.isequal(computed, expected, message)");
- #raw("[res, msg] = asserts.isequal(computed, expected)");

== Argument d'entrée

/ computed: Valeur calculée.
/ expected: Valeur attendue.
/ message: Message d'échec personnalisé optionnel.

== Argument de sortie

/ res: true si l'assertion réussit, false sinon.
/ msg: message d'échec de l'assertion, vide en cas de succès.

== Description

Forme méthode de assert\_isequal.

 Les diagnostics d'échec incluent classe, dimensions et, pour les tableaux denses numériques ou logiques de même taille, le premier index différent.


== Exemples

Equal arrays

``````matlab
asserts.isequal([1 2], [1 2]);
``````

Capture a diagnostic

``````matlab
[res, msg] = asserts.isequal([1 2], [1 3]);
``````


== Voir aussi

#nlink(<assert_functions:assert_isapprox>)[assert\_isapprox];, #nlink(<assert_functions:asserts.notEqual>)[asserts.notEqual];, #nlink(<assert_functions:asserts.diff>)[asserts.diff];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
