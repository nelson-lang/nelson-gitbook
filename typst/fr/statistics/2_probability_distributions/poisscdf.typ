#import "../nelson_help.typ": *

= poisscdf <statistics:2_probability_distributions.poisscdf>

Fonction de répartition de Poisson

== Syntaxe

- #raw("p = poisscdf(x, lambda)");
- #raw("p = poisscdf(x, lambda, 'upper')");

== Argument d'entrée

/ x: tableau numérique réel.
/ lambda: paramètre de taux non négatif.

== Argument de sortie

/ p: probabilités cumulées ou de queue supérieure.

== Description

#strong[poisscdf]; calculé par défaut les probabilités de queue inférieure de Poisson et les probabilités de queue supérieure avec #strong['upper'];.


== Exemple

``````matlab
x = 0:10;
p = poisscdf(x, 4);
q = poisscdf(x, 4, 'upper');
``````


== Voir aussi

#nlink(<statistics:2_probability_distributions.poisspdf>)[poisspdf];, #nlink(<statistics:2_probability_distributions.poissinv>)[poissinv];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
