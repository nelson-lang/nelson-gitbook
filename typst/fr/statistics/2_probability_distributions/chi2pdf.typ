#import "../nelson_help.typ": *

= chi2pdf <statistics:2_probability_distributions.chi2pdf>

Densité de probabilité chi-square

== Syntaxe

- #raw("y = chi2pdf(x, v)");

== Argument d'entrée

/ x: tableau numérique réel : valeurs ou la densité est évaluée.
/ v: tableau numérique réel positif ou scalaire : degrés de liberté.

== Argument de sortie

/ y: valeurs de densité.

== Description

#strong[chi2pdf]; calcule la densité de probabilité chi-square. Les entrées scalaires sont étendues aux tableaux.


== Exemple

``````matlab
x = [0.5 1 2 5];
y = chi2pdf(x, 4);
``````


== Voir aussi

#nlink(<statistics:2_probability_distributions.chi2cdf>)[chi2cdf];, #nlink(<statistics:2_probability_distributions.chi2inv>)[chi2inv];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
