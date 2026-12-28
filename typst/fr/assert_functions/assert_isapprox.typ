#import "nelson_help.typ": *

= assert\_isapprox <assert_functions:assert_isapprox>

Nom historique de asserts.isapprox.

== Syntaxe

- #raw("assert_isapprox(computed, expected)");
- #raw("assert_isapprox(computed, expected, precision)");
- #raw("assert_isapprox(computed, expected, precision, absolute_tolerance)");
- #raw("assert_isapprox(computed, expected, message)");
- #raw("res = assert_isapprox(computed, expected)");
- #raw("[res, msg] = assert_isapprox(computed, expected)");

== Argument d'entrée

/ computed: Valeur numérique calculée.
/ expected: Valeur numérique attendue.
/ precision: Tolérance relative optionnelle.
/ absolute\_tolerance: Tolérance absolue optionnelle.
/ message: Message d'échec personnalisé optionnel.

== Argument de sortie

/ res: true si les valeurs sont approximativement égales, false sinon.
/ msg: Message d'échec de l'assertion, vide en cas de succès.

== Description

#strong[assert\_isapprox]; est conservée pour compatibilité.

 La tolérance absolue s'applique aux tableaux numériques creux et pleins, y compris aux zéros implicites, selon les mêmes règles que asserts.isapprox.

 Pour la documentation complète, utiliser #nlink(<assert_functions:asserts.isapprox>)[asserts.isapprox];.


== Fonction(s) utilisée(s)

isapproxnorm

== Exemples

Appel historique

``````matlab
assert_isapprox(1.23456, 1.23457, 1e-5);
``````

Appel canonique

``````matlab
asserts.isapprox(1, 1 + 1e-8, 0, 1e-7);
``````


== Voir aussi

#nlink(<assert_functions:asserts.isapprox>)[asserts.isapprox];, #nlink(<elementary_functions:7_indexing_dimensions.isapproxnorm>)[isapproxnorm];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
  [2.0.0], [documentée comme nom historique de asserts.isapprox],
)

// Auteur: Allan CORNET
