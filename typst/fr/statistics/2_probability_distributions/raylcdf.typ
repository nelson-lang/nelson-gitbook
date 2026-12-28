#import "../nelson_help.typ": *

= raylcdf <statistics:2_probability_distributions.raylcdf>

Fonction de répartition Rayleigh

== Syntaxe

- #raw("p = raylcdf(x, b)");
- #raw("p = raylcdf(x, b, 'upper')");

== Argument d'entrée

/ x: scalaire réel ou tableau : valeurs.
/ b: scalaire positif ou tableau : paramètre d'échelle.

== Argument de sortie

/ p: tableau : probabilités cumulées.

== Description

#strong[raylcdf]; évalue les probabilités cumulées Rayleigh élément par élément.


== Exemple

``````matlab
p = raylcdf([0 2 4], 2);
q = raylcdf([0 2 4], 2, 'upper');
``````


== Voir aussi

#nlink(<statistics:2_probability_distributions.raylpdf>)[raylpdf];, #nlink(<statistics:2_probability_distributions.raylinv>)[raylinv];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
