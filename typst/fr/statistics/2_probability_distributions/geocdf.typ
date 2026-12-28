#import "../nelson_help.typ": *

= geocdf <statistics:2_probability_distributions.geocdf>

Fonction de répartition géométrique

== Syntaxe

- #raw("y = geocdf(x, p)");
- #raw("y = geocdf(x, p, 'upper')");

== Argument d'entrée

/ x: scalaire réel ou tableau : nombre d'échecs avant le premier succès.
/ p: scalaire ou tableau dans l'intervalle \[0, 1\] : probabilité de succès.
/ 'upper': option pour retourner la probabilité de queue supérieure.

== Argument de sortie

/ y: tableau : valeurs de probabilité.

== Description

#strong[geocdf]; évalue les probabilités cumulées géométriques élément par élément.


== Exemple

``````matlab
x = [0 1 2 5];
y = geocdf(x, 0.25);
``````


== Voir aussi

#nlink(<statistics:2_probability_distributions.geopdf>)[geopdf];, #nlink(<statistics:2_probability_distributions.geoinv>)[geoinv];, #nlink(<statistics:2_probability_distributions.geornd>)[geornd];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
