#import "../nelson_help.typ": *

= gevcdf <statistics:2_probability_distributions.gevcdf>

Fonction de répartition de loi extrême généralisée

== Syntaxe

- #raw("p = gevcdf(x, k, sigma, mu)");
- #raw("p = gevcdf(x, k, sigma, mu, 'upper')");

== Argument d'entrée

/ x: tableau réel : valeurs.
/ k: tableau réel : paramètre de forme.
/ sigma: tableau réel positif : paramètre d'échelle.
/ mu: tableau réel : paramètre de position.

== Argument de sortie

/ p: tableau : probabilités cumulées.

== Description

#strong[gevcdf]; calcule les probabilités de queue inférieure par défaut et de queue supérieure avec #strong['upper'];.


== Exemple

``````matlab
x = [-2 -1 0 1 2];
p = gevcdf(x, 0.2, 1, 0);
``````


== Voir aussi

#nlink(<statistics:2_probability_distributions.gevpdf>)[gevpdf];, #nlink(<statistics:2_probability_distributions.gevinv>)[gevinv];, #nlink(<statistics:2_probability_distributions.gevrnd>)[gevrnd];, #nlink(<statistics:2_probability_distributions.gevstat>)[gevstat];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
