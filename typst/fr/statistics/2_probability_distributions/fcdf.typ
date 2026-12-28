#import "../nelson_help.typ": *

= fcdf <statistics:2_probability_distributions.fcdf>

Fonction de répartition F

== Syntaxe

- #raw("p = fcdf(x, v1, v2)");
- #raw("p = fcdf(x, v1, v2, 'upper')");

== Argument d'entrée

/ x: tableau numérique réel : valeurs ou la distribution est évaluée.
/ v1: tableau numérique réel positif ou scalaire : degrés de liberté du numérateur.
/ v2: tableau numérique réel positif ou scalaire : degrés de liberté du dénominateur.

== Argument de sortie

/ p: probabilités cumulées ou probabilités de queue supérieure.

== Description

#strong[fcdf]; calculé par défaut les probabilités de queue inférieure de la distribution F et les probabilités de queue supérieure avec #strong['upper'];.


== Exemple

``````matlab
x = [0.5 1 2 5];
p = fcdf(x, 5, 20);
q = fcdf(x, 5, 20, 'upper');
``````


== Voir aussi

#nlink(<statistics:2_probability_distributions.fpdf>)[fpdf];, #nlink(<statistics:2_probability_distributions.finv>)[finv];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
