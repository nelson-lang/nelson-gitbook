#import "../nelson_help.typ": *

= hess <linear_algebra:2_decompositions.hess>

Forme de Hessenberg d'une matrice carrée.

== Syntaxe

- #raw("H = hess(A)");
- #raw("[P, H] = hess(A)");

== Argument d'entrée

/ A: matrice numérique carrée.

== Argument de sortie

/ H: matrice de Hessenberg supérieure semblable a A.
/ P: matrice de transformation unitaire verifiant A \= P \* H \* P'.

== Description

hess réduit une matrice numérique carrée en forme de Hessenberg supérieure par transformations unitaires de similarité.

 Avec deux sorties, hess renvoie aussi la matrice de transformation accumulée P telle que A \= P \* H \* P'.


== Fonction(s) utilisée(s)

LAPACK

== Exemple

Calculer une forme de Hessenberg et vérifier le résidu de similarité.

``````matlab
A = [1 2 3; 4 5 6; 7 8 10];
[P, H] = hess(A);
residual = norm(A - P * H * transpose(P), 'fro')
``````


== Voir aussi

#nlink(<linear_algebra:3_eigen_singular_values.schur>)[schur];, #nlink(<linear_algebra:3_eigen_singular_values.eig>)[eig];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
