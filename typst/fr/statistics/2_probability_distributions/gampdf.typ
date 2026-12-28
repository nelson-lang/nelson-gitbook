#import "../nelson_help.typ": *

= gampdf <statistics:2_probability_distributions.gampdf>

Densité de probabilité gamma

== Syntaxe

- #raw("y = gampdf(x, a)");
- #raw("y = gampdf(x, a, b)");

== Argument d'entrée

/ x: tableau numérique réel.
/ a: paramètre de forme positif.
/ b: paramètre d'échelle positif, 1 par défaut.

== Argument de sortie

/ y: valeurs de densité de probabilité.

== Description

#strong[gampdf]; calcule les valeurs de densité de la distribution gamma.


== Exemple

``````matlab
x = [0 0.5 1 2 5];
y = gampdf(x, 2, 3);
``````


== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
