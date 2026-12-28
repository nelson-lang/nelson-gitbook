#import "../nelson_help.typ": *

= unifpdf <statistics:2_probability_distributions.unifpdf>

Densité de probabilité uniforme continue

== Syntaxe

- #raw("y = unifpdf(x)");
- #raw("y = unifpdf(x, a, b)");

== Argument d'entrée

/ x: tableau numérique réel.
/ a: borne inférieure, 0 par défaut.
/ b: borne supérieure, 1 par défaut.

== Argument de sortie

/ y: valeurs de densité de probabilité.

== Description

#strong[unifpdf]; calcule les valeurs de densité de la distribution uniforme continue.


== Exemple

``````matlab
x = 0:0.25:1;
y = unifpdf(x);
``````


== Voir aussi

#nlink(<statistics:2_probability_distributions.unifcdf>)[unifcdf];, #nlink(<statistics:2_probability_distributions.unifinv>)[unifinv];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
