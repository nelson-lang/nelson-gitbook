#import "../nelson_help.typ": *

= gevpdf <statistics:2_probability_distributions.gevpdf>

Densité de probabilité de loi extrême généralisée

== Syntaxe

- #raw("y = gevpdf(x, k, sigma, mu)");

== Argument d'entrée

/ x: tableau réel : valeurs.
/ k: tableau réel : paramètre de forme.
/ sigma: tableau réel positif : paramètre d'échelle.
/ mu: tableau réel : paramètre de position.

== Argument de sortie

/ y: tableau : valeurs de densité.

== Description

#strong[gevpdf]; calcule les densités de loi extrême généralisée élément par élément.


== Exemple

``````matlab
x = [-2 -1 0 1 2];
y = gevpdf(x, 0.2, 1, 0);
``````


== Voir aussi

#nlink(<statistics:2_probability_distributions.gevcdf>)[gevcdf];, #nlink(<statistics:2_probability_distributions.gevinv>)[gevinv];, #nlink(<statistics:2_probability_distributions.gevrnd>)[gevrnd];, #nlink(<statistics:2_probability_distributions.gevstat>)[gevstat];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
