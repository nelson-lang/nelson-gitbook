#import "../nelson_help.typ": *

= nbininv <statistics:2_probability_distributions.nbininv>

Inverse de répartition binomiale négative

== Syntaxe

- #raw("x = nbininv(y, r, p)");

== Argument d'entrée

/ y: probabilités dans l'intervalle \[0, 1\].
/ r: scalaire positif ou tableau : nombre de succès.
/ p: scalaire ou tableau dans l'intervalle \[0, 1\] : probabilité de succès.

== Argument de sortie

/ x: valeurs inversés.

== Description

#strong[nbininv]; calcule l'inverse de répartition de la loi binomiale négative.


== Exemple

``````matlab
y = [0.1 0.5 0.9];
x = nbininv(y, 3, 0.4);
``````


== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
