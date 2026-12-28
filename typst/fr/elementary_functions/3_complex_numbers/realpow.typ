#import "../nelson_help.typ": *

= realpow <elementary_functions:3_complex_numbers.realpow>

Puissance élément par élément avec résultat réel.

== Syntaxe

- #raw("Z = realpow(X, Y)");

== Argument d'entrée

/ X: Valeurs réelles de base.
/ Y: Valeurs réelles d'exposant.

== Argument de sortie

/ Z: résultat de X .^ Y lorsque toutes les valeurs sont réelles.

== Description

#strong[realpow]; calcule les puissances élément par élément et retourne une erreur si une entrée ou le résultat est complexe.

 #strong[X]; et #strong[Y]; doivent avoir des tailles compatibles pour la puissance élément par élément.


== Exemple

``````matlab
X = -2 * ones(3, 3);
Y = pascal(3);
Z = realpow(X, Y)
``````


== Voir aussi

#nlink(<operators:power>)[power];, #nlink(<elementary_functions:2_elementary_math.sqrt>)[sqrt];, #nlink(<elementary_functions:2_elementary_math.log>)[log];, #nlink(<elementary_functions:2_elementary_math.nthroot>)[nthroot];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
