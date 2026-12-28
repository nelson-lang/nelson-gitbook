#import "../nelson_help.typ": *

= unifstat <statistics:2_probability_distributions.unifstat>

Moyenne et variance uniformes continues

== Syntaxe

- #raw("[m, v] = unifstat(a, b)");

== Argument d'entrée

/ a: scalaire réel ou tableau : borne inférieure.
/ b: scalaire réel ou tableau : borne supérieure.

== Argument de sortie

/ m: tableau : moyennes.
/ v: tableau : variances.

== Description

#strong[unifstat]; renvoie la moyenne et la variance élément par élément de lois uniformes continues.

 Les bornes scalaires sont étendues pour correspondre aux bornes tableau. Les intervalles invalides produisent des valeurs NaN.


== Exemple

``````matlab
[m, v] = unifstat(0, 1);
a = 1:6;
b = 2 * a;
[m2, v2] = unifstat(a, b);
``````


== Voir aussi

#nlink(<statistics:2_probability_distributions.unifpdf>)[unifpdf];, #nlink(<statistics:2_probability_distributions.unifcdf>)[unifcdf];, #nlink(<statistics:2_probability_distributions.unifinv>)[unifinv];, #nlink(<statistics:2_probability_distributions.unifrnd>)[unifrnd];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
