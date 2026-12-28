#import "../nelson_help.typ": *

= wblpdf <statistics:2_probability_distributions.wblpdf>

Densité de probabilité Weibull

== Syntaxe

- #raw("y = wblpdf(x)");
- #raw("y = wblpdf(x, a)");
- #raw("y = wblpdf(x, a, b)");

== Argument d'entrée

/ x: scalaire réel ou tableau : valeurs.
/ a: scalaire positif ou tableau : paramètre d'échelle. La valeur par défaut est 1.
/ b: scalaire positif ou tableau : paramètre de forme. La valeur par défaut est 1.

== Argument de sortie

/ y: tableau : valeurs de densité.

== Description

#strong[wblpdf]; évalue les densités Weibull élément par élément.


== Exemple

``````matlab
x = [0 2 4];
y = wblpdf(x, 2, 3);
``````


== Voir aussi

#nlink(<statistics:2_probability_distributions.wblcdf>)[wblcdf];, #nlink(<statistics:2_probability_distributions.wblinv>)[wblinv];, #nlink(<statistics:2_probability_distributions.wblrnd>)[wblrnd];, #nlink(<statistics:2_probability_distributions.wblstat>)[wblstat];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
