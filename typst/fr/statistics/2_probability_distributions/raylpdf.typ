#import "../nelson_help.typ": *

= raylpdf <statistics:2_probability_distributions.raylpdf>

Densité de probabilité Rayleigh

== Syntaxe

- #raw("y = raylpdf(x, b)");

== Argument d'entrée

/ x: scalaire réel ou tableau : valeurs.
/ b: scalaire positif ou tableau : paramètre d'échelle.

== Argument de sortie

/ y: tableau : valeurs de densité.

== Description

#strong[raylpdf]; évalue les densités Rayleigh élément par élément.


== Exemple

``````matlab
x = [0 2 4];
y = raylpdf(x, 2);
``````


== Voir aussi

#nlink(<statistics:2_probability_distributions.raylcdf>)[raylcdf];, #nlink(<statistics:2_probability_distributions.raylinv>)[raylinv];, #nlink(<statistics:2_probability_distributions.raylrnd>)[raylrnd];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
