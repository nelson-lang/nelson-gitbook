#import "../nelson_help.typ": *

= gamcdf <statistics:2_probability_distributions.gamcdf>

Fonction de répartition gamma

== Syntaxe

- #raw("p = gamcdf(x, a)");
- #raw("p = gamcdf(x, a, b)");
- #raw("p = gamcdf(x, a, b, 'upper')");

== Argument d'entrée

/ x: tableau numérique réel.
/ a: paramètre de forme positif.
/ b: paramètre d'échelle positif, 1 par défaut.

== Argument de sortie

/ p: probabilités cumulées ou de queue supérieure.

== Description

#strong[gamcdf]; calculé par défaut les probabilités de queue inférieure gamma et les probabilités de queue supérieure avec #strong['upper'];.


== Exemple

``````matlab
x = [0 0.5 1 2 5];
p = gamcdf(x, 2, 3);
q = gamcdf(x, 2, 3, 'upper');
``````


== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
