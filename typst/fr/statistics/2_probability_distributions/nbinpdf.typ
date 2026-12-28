#import "../nelson_help.typ": *

= nbinpdf <statistics:2_probability_distributions.nbinpdf>

Probabilités binomiales négatives

== Syntaxe

- #raw("y = nbinpdf(x, r, p)");

== Argument d'entrée

/ x: tableau numérique réel : nombre d'échecs.
/ r: scalaire positif ou tableau : nombre de succès.
/ p: scalaire ou tableau dans l'intervalle \[0, 1\] : probabilité de succès.

== Argument de sortie

/ y: probabilités.

== Description

#strong[nbinpdf]; calcule les probabilités de la loi binomiale négative.


== Exemple

``````matlab
x = 0:5;
y = nbinpdf(x, 3, 0.4);
``````


== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
