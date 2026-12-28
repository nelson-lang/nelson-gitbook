#import "../nelson_help.typ": *

= geoinv <statistics:2_probability_distributions.geoinv>

Inverse de la fonction de répartition géométrique

== Syntaxe

- #raw("x = geoinv(y, p)");

== Argument d'entrée

/ y: scalaire réel ou tableau : valeurs de probabilité.
/ p: scalaire ou tableau dans l'intervalle \[0, 1\] : probabilité de succès.

== Argument de sortie

/ x: tableau : valeurs de probabilité inverse.

== Description

#strong[geoinv]; évalue les probabilités cumulées inversés géométriques élément par élément.


== Exemple

``````matlab
y = [0 0.25 0.9];
x = geoinv(y, 0.25);
``````


== Voir aussi

#nlink(<statistics:2_probability_distributions.geopdf>)[geopdf];, #nlink(<statistics:2_probability_distributions.geocdf>)[geocdf];, #nlink(<statistics:2_probability_distributions.geornd>)[geornd];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
