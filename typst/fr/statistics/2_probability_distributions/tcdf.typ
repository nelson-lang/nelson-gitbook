#import "../nelson_help.typ": *

= tcdf <statistics:2_probability_distributions.tcdf>

Fonction de répartition de Student t

== Syntaxe

- #raw("p = tcdf(x, v)");
- #raw("p = tcdf(x, v, 'upper')");

== Argument d'entrée

/ x: tableau numérique réel : valeurs ou la distribution est évaluée.
/ v: tableau numérique réel positif ou scalaire : degrés de liberté.

== Argument de sortie

/ p: probabilités cumulées ou probabilités de queue supérieure.

== Description

#strong[tcdf]; calculé par défaut les probabilités de queue inférieure de Student t et les probabilités de queue supérieure avec #strong['upper'];.


== Exemple

``````matlab
x = [-3 -1 0 1 3];
p = tcdf(x, 5);
q = tcdf(x, 5, 'upper');
``````


== Voir aussi

#nlink(<statistics:2_probability_distributions.tpdf>)[tpdf];, #nlink(<statistics:2_probability_distributions.tinv>)[tinv];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
