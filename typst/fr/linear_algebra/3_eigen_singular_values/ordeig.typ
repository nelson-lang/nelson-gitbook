#import "../nelson_help.typ": *

= ordeig <linear_algebra:3_eigen_singular_values.ordeig>

Valeurs propres d'une matrice sous forme de Schur.

== Syntaxe

- #raw("E = ordeig(T)");
- #raw("E = ordeig(AA, BB)");

== Argument d'entrée

/ T: matrice sous forme de Schur.
/ AA, BB: matrices sous forme de Schur généralisée.

== Argument de sortie

/ E: vecteur colonne des valeurs propres, dans leur ordre sur la diagonale.

== Description

#strong[ordeig]; renvoie les valeurs propres dans l'ordre des blocs diagonaux, comme l'attendent #strong[ordschur]; et #strong[ordqz];.


== Exemple

``````matlab
T = schur([1 2; 3 4]);
ordeig(T)
``````


== Voir aussi

#nlink(<linear_algebra:3_eigen_singular_values.schur>)[schur];, #nlink(<linear_algebra:3_eigen_singular_values.qz>)[qz];, #nlink(<linear_algebra:3_eigen_singular_values.ordschur>)[ordschur];, #nlink(<linear_algebra:3_eigen_singular_values.ordqz>)[ordqz];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
