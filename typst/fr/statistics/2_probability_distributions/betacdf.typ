#import "../nelson_help.typ": *

= betacdf <statistics:2_probability_distributions.betacdf>

Fonction de répartition beta

== Syntaxe

- #raw("p = betacdf(x, a, b)");
- #raw("p = betacdf(x, a, b, 'upper')");

== Argument d'entrée

/ x: tableau numérique réel.
/ a: premier paramètre de forme positif.
/ b: second paramètre de forme positif.

== Argument de sortie

/ p: probabilités cumulées ou de queue supérieure.

== Description

#strong[betacdf]; calculé par défaut les probabilités de queue inférieure beta et les probabilités de queue supérieure avec #strong['upper'];.


== Exemple

``````matlab
x = [0 0.1 0.5 0.9 1];
p = betacdf(x, 2, 5);
q = betacdf(x, 2, 5, 'upper');
``````


== Voir aussi

#nlink(<statistics:2_probability_distributions.betapdf>)[betapdf];, #nlink(<statistics:2_probability_distributions.betainv>)[betainv];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
