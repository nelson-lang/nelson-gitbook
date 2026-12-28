#import "../nelson_help.typ": *

= tinv <statistics:2_probability_distributions.tinv>

Fonction de répartition inverse de Student t

== Syntaxe

- #raw("x = tinv(p, v)");

== Argument d'entrée

/ p: tableau numérique réel : probabilités.
/ v: tableau numérique réel positif ou scalaire : degrés de liberté.

== Argument de sortie

/ x: valeurs inversés de queue inférieure de Student t.

== Description

#strong[tinv]; calcule les probabilités inversés de queue inférieure de Student t.


== Exemple

``````matlab
p = [0.025 0.5 0.975];
x = tinv(p, 5);
``````


== Voir aussi

#nlink(<statistics:2_probability_distributions.tcdf>)[tcdf];, #nlink(<statistics:2_probability_distributions.tpdf>)[tpdf];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
