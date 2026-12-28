#import "../nelson_help.typ": *

= fpdf <statistics:2_probability_distributions.fpdf>

Densité de probabilité F

== Syntaxe

- #raw("y = fpdf(x, v1, v2)");

== Argument d'entrée

/ x: tableau numérique réel : valeurs ou la distribution est évaluée.
/ v1: tableau numérique réel positif ou scalaire : degrés de liberté du numérateur.
/ v2: tableau numérique réel positif ou scalaire : degrés de liberté du dénominateur.

== Argument de sortie

/ y: valeurs de densité de probabilité.

== Description

#strong[fpdf]; calcule les valeurs de densité de probabilité de la distribution F. Les entrées scalaires sont étendues a la taille des tableaux.


== Exemple

``````matlab
x = [0.5 1 2 5];
y = fpdf(x, 5, 20);
``````


== Voir aussi

#nlink(<statistics:2_probability_distributions.fcdf>)[fcdf];, #nlink(<statistics:2_probability_distributions.finv>)[finv];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
