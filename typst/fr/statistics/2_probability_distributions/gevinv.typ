#import "../nelson_help.typ": *

= gevinv <statistics:2_probability_distributions.gevinv>

Inverse de répartition de loi extrême généralisée

== Syntaxe

- #raw("x = gevinv(p, k, sigma, mu)");

== Argument d'entrée

/ p: tableau réel dans \[0, 1\] : probabilités.
/ k: tableau réel : paramètre de forme.
/ sigma: tableau réel positif : paramètre d'échelle.
/ mu: tableau réel : paramètre de position.

== Argument de sortie

/ x: tableau : quantiles.

== Description

#strong[gevinv]; calcule les quantiles de loi extrême généralisée élément par élément.


== Exemple

``````matlab
p = [0.1 0.5 0.9];
x = gevinv(p, 0.2, 1, 0);
``````


== Voir aussi

#nlink(<statistics:2_probability_distributions.gevpdf>)[gevpdf];, #nlink(<statistics:2_probability_distributions.gevcdf>)[gevcdf];, #nlink(<statistics:2_probability_distributions.gevrnd>)[gevrnd];, #nlink(<statistics:2_probability_distributions.gevstat>)[gevstat];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
