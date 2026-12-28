#import "nelson_help.typ": *

= asserts.notApprox <assert_functions:asserts.notApprox>

Vérifie que deux valeurs numériques ne sont pas approximativement égales.

== Syntaxe

- #raw("asserts.notApprox(computed, expected, relTol)");
- #raw("asserts.notApprox(computed, expected, relTol, absTol)");
- #raw("[res, msg] = asserts.notApprox(computed, expected, relTol)");

== Argument d'entrée

/ computed: Valeur numérique calculée.
/ expected: Valeur qui ne doit pas être approximativement égale à computed.
/ relTol: Tolérance relative finie non négative.
/ absTol: Tolérance absolue finie non négative optionnelle.

== Argument de sortie

/ res: true si l'assertion réussit, false sinon.
/ msg: message d'échec de l'assertion, vide en cas de succès.

== Description

L'assertion réussit lorsque asserts.isapprox échouerait.

 Les deux tolérances doivent être des scalaires numériques finis non négatifs.


== Exemples

Different numeric values

``````matlab
asserts.notApprox(1, 2, eps);
``````

Capture approximate equality

``````matlab
[res, msg] = asserts.notApprox(1, 1, eps);
``````


== Voir aussi

#nlink(<assert_functions:asserts.isapprox>)[asserts.isapprox];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
