#import "nelson_help.typ": *

= makima <special_functions:makima>

Interpolation cubique d'Akima modifiée.

== Syntaxe

- #raw("yq = makima(x, y, xq)");
- #raw("pp = makima(x, y)");

== Argument d'entrée

/ x: Points d'échantillonnage.
/ y: Valeurs d'échantillonnage.
/ xq: Points de requête.

== Argument de sortie

/ yq: Valeurs interpolées.
/ pp: Structure polynomiale par morceaux.

== Description

#strong[makima]; est une fonction de commodité pour l'interpolation d'Akima modifiée en une dimension.

 Avec deux entrées, elle retourne une structure polynomiale par morceaux evaluable avec #strong[ppval];.


== Exemple

``````matlab
x = [0 1 2.5 3.6 5 7 8.1 10];
y = cos(x);
yq = makima(x, y, 0:0.25:10)
``````


== Voir aussi

#nlink(<special_functions:interp1>)[interp1];, #nlink(<special_functions:pchip>)[pchip];, #nlink(<polynomial_functions:ppval>)[ppval];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Auteur: Allan CORNET
