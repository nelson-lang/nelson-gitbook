#import "../nelson_help.typ": *

= binocdf <statistics:2_probability_distributions.binocdf>

Fonction de répartition binomiale

== Syntaxe

- #raw("p = binocdf(x, n, prob)");
- #raw("p = binocdf(x, n, prob, 'upper')");

== Argument d'entrée

/ x: tableau numérique réel.
/ n: nombre entier non négatif d'essais.
/ prob: probabilité de succès dans \[0,1\].

== Argument de sortie

/ p: probabilités cumulées ou de queue supérieure.

== Description

#strong[binocdf]; calculé par défaut les probabilités de queue inférieure binomiale et les probabilités de queue supérieure avec #strong['upper'];.


== Exemple

``````matlab
x = 0:10;
p = binocdf(x, 10, 0.4);
q = binocdf(x, 10, 0.4, 'upper');
``````


== Voir aussi

#nlink(<statistics:2_probability_distributions.binopdf>)[binopdf];, #nlink(<statistics:2_probability_distributions.binoinv>)[binoinv];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
