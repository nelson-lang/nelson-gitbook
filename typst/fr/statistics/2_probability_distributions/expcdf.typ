#import "../nelson_help.typ": *

= expcdf <statistics:2_probability_distributions.expcdf>

Fonction de répartition exponentielle

== Syntaxe

- #raw("p = expcdf(x)");
- #raw("p = expcdf(x, mu)");
- #raw("p = expcdf(x, mu, 'upper')");

== Argument d'entrée

/ x: tableau numérique réel.
/ mu: moyenne positive, 1 par défaut.

== Argument de sortie

/ p: probabilités cumulées ou de queue supérieure.

== Description

#strong[expcdf]; calculé par défaut les probabilités de queue inférieure exponentielle et les probabilités de queue supérieure avec #strong['upper'];.


== Exemple

``````matlab
x = [0 0.5 1 2];
p = expcdf(x, 3);
q = expcdf(x, 3, 'upper');
``````


== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
