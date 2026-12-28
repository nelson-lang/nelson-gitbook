#import "../nelson_help.typ": *

= evinv <statistics:2_probability_distributions.evinv>

Inverse de la fonction de répartition de la loi extrême value

== Syntaxe

- #raw("x = evinv(p)");
- #raw("x = evinv(p, mu)");
- #raw("x = evinv(p, mu, sigma)");

== Argument d'entrée

/ p: scalaire ou tableau : probabilités.
/ mu: scalaire ou tableau réel : paramètre de position. La valeur par défaut est 0.
/ sigma: scalaire ou tableau positif : paramètre d'échelle. La valeur par défaut est 1.

== Argument de sortie

/ x: tableau : valeurs inversés.

== Description

#strong[evinv]; évalue élément par élément l'inverse de la fonction de répartition de la loi extrême value.


== Exemple

``````matlab
p = [0.1 0.5 0.9];
x = evinv(p, 0, 1);
``````


== Voir aussi

#nlink(<statistics:2_probability_distributions.evpdf>)[evpdf];, #nlink(<statistics:2_probability_distributions.evcdf>)[evcdf];, #nlink(<statistics:2_probability_distributions.evrnd>)[evrnd];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
