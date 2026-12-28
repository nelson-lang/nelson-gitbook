#import "../nelson_help.typ": *

= gevrnd <statistics:2_probability_distributions.gevrnd>

Nombres aléatoires de loi extrême généralisée

== Syntaxe

- #raw("r = gevrnd(k, sigma, mu)");
- #raw("r = gevrnd(k, sigma, mu, sz)");
- #raw("r = gevrnd(k, sigma, mu, sz1, ..., szN)");

== Argument d'entrée

/ k: tableau réel : paramètre de forme.
/ sigma: tableau réel positif : paramètre d'échelle.
/ mu: tableau réel : paramètre de position.

== Argument de sortie

/ r: tableau : valeurs aléatoires.

== Description

#strong[gevrnd]; génère des valeurs aléatoires de loi extrême généralisée.


== Exemple

``````matlab
r = gevrnd(0.2, 1, 0, 2, 3);
``````


== Voir aussi

#nlink(<statistics:2_probability_distributions.gevpdf>)[gevpdf];, #nlink(<statistics:2_probability_distributions.gevcdf>)[gevcdf];, #nlink(<statistics:2_probability_distributions.gevinv>)[gevinv];, #nlink(<statistics:2_probability_distributions.gevstat>)[gevstat];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
