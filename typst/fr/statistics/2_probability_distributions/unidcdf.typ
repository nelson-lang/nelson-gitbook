#import "../nelson_help.typ": *

= unidcdf <statistics:2_probability_distributions.unidcdf>

Fonction de répartition uniforme discrète

== Syntaxe

- #raw("p = unidcdf(x, n)");

== Argument d'entrée

/ x: tableau numérique réel.
/ n: scalaire entier positif ou tableau : valeur maximale.

== Argument de sortie

/ p: probabilités cumulées.

== Description

#strong[unidcdf]; calcule les probabilités cumulées de la loi uniforme discrète sur les entiers de 1 a #strong[n];.


== Exemple

``````matlab
x = 0:6;
p = unidcdf(x, 5);
``````


== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
