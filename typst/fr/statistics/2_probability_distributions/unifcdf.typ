#import "../nelson_help.typ": *

= unifcdf <statistics:2_probability_distributions.unifcdf>

Fonction de répartition uniforme continue

== Syntaxe

- #raw("p = unifcdf(x)");
- #raw("p = unifcdf(x, a, b)");
- #raw("p = unifcdf(..., 'upper')");

== Argument d'entrée

/ x: tableau numérique réel.
/ a: borne inférieure, 0 par défaut.
/ b: borne supérieure, 1 par défaut.

== Argument de sortie

/ p: probabilités cumulées ou de queue supérieure.

== Description

#strong[unifcdf]; calculé par défaut les probabilités de queue inférieure uniforme continue et les probabilités de queue supérieure avec #strong['upper'];.


== Exemple

``````matlab
x = 0:0.25:1;
p = unifcdf(x);
q = unifcdf(x, 'upper');
``````


== Voir aussi

#nlink(<statistics:2_probability_distributions.unifpdf>)[unifpdf];, #nlink(<statistics:2_probability_distributions.unifinv>)[unifinv];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
