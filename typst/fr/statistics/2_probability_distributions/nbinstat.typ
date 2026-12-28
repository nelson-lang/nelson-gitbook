#import "../nelson_help.typ": *

= nbinstat <statistics:2_probability_distributions.nbinstat>

Moyenne et variance binomiales négatives

== Syntaxe

- #raw("m = nbinstat(r, p)");
- #raw("[m, v] = nbinstat(r, p)");

== Argument d'entrée

/ r: scalaire positif ou tableau : nombre de succès.
/ p: scalaire ou tableau dans l'intervalle \[0, 1\] : probabilité de succès.

== Argument de sortie

/ m: moyennes.
/ v: variances.

== Description

#strong[nbinstat]; calcule la moyenne et la variance de la loi binomiale négative.


== Exemple

``````matlab
[m, v] = nbinstat([1 3], [0.5 0.4]);
``````


== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
