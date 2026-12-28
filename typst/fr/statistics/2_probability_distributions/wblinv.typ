#import "../nelson_help.typ": *

= wblinv <statistics:2_probability_distributions.wblinv>

Inverse de la fonction de répartition Weibull

== Syntaxe

- #raw("x = wblinv(p)");
- #raw("x = wblinv(p, a)");
- #raw("x = wblinv(p, a, b)");

== Argument d'entrée

/ p: scalaire réel ou tableau : valeurs de probabilité.
/ a: scalaire positif ou tableau : paramètre d'échelle. La valeur par défaut est 1.
/ b: scalaire positif ou tableau : paramètre de forme. La valeur par défaut est 1.

== Argument de sortie

/ x: tableau : valeurs de probabilité inverse.

== Description

#strong[wblinv]; évalue les probabilités cumulées inversés Weibull élément par élément.


== Exemple

``````matlab
p = [0 0.5 0.9];
x = wblinv(p, 2, 3);
``````


== Voir aussi

#nlink(<statistics:2_probability_distributions.wblpdf>)[wblpdf];, #nlink(<statistics:2_probability_distributions.wblcdf>)[wblcdf];, #nlink(<statistics:2_probability_distributions.wblrnd>)[wblrnd];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
