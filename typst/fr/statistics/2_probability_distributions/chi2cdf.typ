#import "../nelson_help.typ": *

= chi2cdf <statistics:2_probability_distributions.chi2cdf>

Fonction de répartition chi-square

== Syntaxe

- #raw("p = chi2cdf(x, v)");
- #raw("p = chi2cdf(x, v, 'upper')");

== Argument d'entrée

/ x: tableau numérique réel : valeurs ou la distribution est évaluée.
/ v: tableau numérique réel positif ou scalaire : degrés de liberté.

== Argument de sortie

/ p: probabilités cumulées ou probabilités de queue supérieure.

== Description

#strong[chi2cdf]; calcule les probabilités chi-square de queue inférieure par défaut et de queue supérieure avec #strong['upper'];.


== Exemple

``````matlab
x = [0.5 1 2 5];
p = chi2cdf(x, 4);
q = chi2cdf(x, 4, 'upper');
``````


== Voir aussi

#nlink(<statistics:2_probability_distributions.chi2pdf>)[chi2pdf];, #nlink(<statistics:2_probability_distributions.chi2inv>)[chi2inv];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
