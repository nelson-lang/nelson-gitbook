#import "../nelson_help.typ": *

= tpdf <statistics:2_probability_distributions.tpdf>

Densité de probabilité de Student t

== Syntaxe

- #raw("y = tpdf(x, v)");

== Argument d'entrée

/ x: tableau numérique réel : valeurs ou la distribution est évaluée.
/ v: tableau numérique réel positif ou scalaire : degrés de liberté.

== Argument de sortie

/ y: valeurs de densité de probabilité.

== Description

#strong[tpdf]; calcule les valeurs de densité de probabilité de Student t. Les entrées scalaires sont étendues a la taille des tableaux.


== Exemple

``````matlab
x = [-3 -1 0 1 3];
y = tpdf(x, 5);
``````


== Voir aussi

#nlink(<statistics:2_probability_distributions.tcdf>)[tcdf];, #nlink(<statistics:2_probability_distributions.tinv>)[tinv];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
