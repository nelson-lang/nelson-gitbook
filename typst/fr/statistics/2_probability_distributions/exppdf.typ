#import "../nelson_help.typ": *

= exppdf <statistics:2_probability_distributions.exppdf>

Densité de probabilité exponentielle

== Syntaxe

- #raw("y = exppdf(x)");
- #raw("y = exppdf(x, mu)");

== Argument d'entrée

/ x: tableau numérique réel.
/ mu: moyenne positive, 1 par défaut.

== Argument de sortie

/ y: valeurs de densité de probabilité.

== Description

#strong[exppdf]; calcule les valeurs de densité de la distribution exponentielle.


== Exemple

``````matlab
x = [0 0.5 1 2];
y = exppdf(x, 3);
``````


== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
