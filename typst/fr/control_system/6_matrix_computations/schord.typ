#import "../nelson_help.typ": *

= schord <control_system:6_matrix_computations.schord>

Ordonne une décomposition de Schur.

== Syntaxe

- #raw("[Qo, To] = schord(Qi, Ti, index)");

== Argument d'entrée

/ Qi: matrice de vecteurs de Schur orthogonale ou unitaire.
/ Ti: matrice de Schur triangulaire supérieure.
/ index: clés d'ordre pour les entrées diagonales.

== Argument de sortie

/ Qo: matrice de vecteurs de Schur ordonnée.
/ To: matrice de Schur ordonnée.

== Description

#strong[schord]; applique des rotations unitaires adjacentes pour ordonner une décomposition de Schur selon les valeurs croissantes de #strong[index];.


== Exemple

``````matlab

A = [1 2; 3 4];
[Q, T] = schur(A);
[Qo, To] = schord(Q, T, [2 1])

``````


== Voir aussi

#nlink(<linear_algebra:3_eigen_singular_values.schur>)[schur];, #nlink(<control_system:6_matrix_computations.bdschur>)[bdschur];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
