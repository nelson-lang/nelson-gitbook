#import "../nelson_help.typ": *

= nbincdf <statistics:2_probability_distributions.nbincdf>

Fonction de répartition binomiale négative

== Syntaxe

- #raw("pout = nbincdf(x, r, p)");
- #raw("pout = nbincdf(x, r, p, 'upper')");

== Argument d'entrée

/ x: tableau numérique réel : nombre d'échecs.
/ r: scalaire positif ou tableau : nombre de succès.
/ p: scalaire ou tableau dans l'intervalle \[0, 1\] : probabilité de succès.

== Argument de sortie

/ pout: probabilités cumulées.

== Description

#strong[nbincdf]; calcule les probabilités cumulées de la loi binomiale négative.


== Exemple

``````matlab
x = 0:5;
pout = nbincdf(x, 3, 0.4);
``````


== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
