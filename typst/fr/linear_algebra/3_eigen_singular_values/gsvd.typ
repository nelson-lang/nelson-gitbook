#import "../nelson_help.typ": *

= gsvd <linear_algebra:3_eigen_singular_values.gsvd>

Décomposition en valeurs singulières généralisées.

== Syntaxe

- #raw("sigma = gsvd(A, B)");
- #raw("[U, V, X, C, S] = gsvd(A, B)");
- #raw("[U, V, X, C, S] = gsvd(A, B, 'econ')");

== Argument d'entrée

/ A: une matrice m x p single ou double.
/ B: une matrice n x p single ou double.
/ 0 ou 'econ': #strong[U];, #strong[V];, #strong[C]; et #strong[S]; en taille économique.

== Argument de sortie

/ sigma: valeurs singulières généralisées #strong[sqrt(diag(C'\*C) .\/ diag(S'\*S))]; par ordre croissant.
/ U, V: matrices unitaires.
/ X: une matrice p x q, q étant le rang de #strong[\[A; B\]];.
/ C, S: matrices diagonales positives avec #strong[C'\*C + S'\*S \= eye(q)];.

== Description

#strong[\[U, V, X, C, S\] \= gsvd(A, B)]; renvoie #strong[A \= U\*C\*X']; et #strong[B \= V\*S\*X'];. La diagonale de #strong[C]; croît et celle de #strong[S]; décroît.

 Quand #strong[m \< q];, les valeurs non nulles de #strong[C]; sont sur la diagonale qui commence à la colonne #strong[q - m + 1]; ; les valeurs de #strong[S]; sont toujours sur sa diagonale principale.

 #strong[sigma \= gsvd(A, B)]; renvoie les valeurs singulières généralisées ; une valeur nulle de #strong[S]; donne #strong[Inf];.

 La décomposition vient d'une factorisation QR avec pivotage des colonnes de #strong[\[A; B\]];, qui fixe #strong[q];, suivie d'une décomposition cosinus-sinus de son facteur orthogonal.


== Exemple

``````matlab
A = [1 2; 3 4; 5 6; 7 8];
B = [1 0; 1 1];
sigma = gsvd(A, B)
[U, V, X, C, S] = gsvd(A, B);
norm(U * C * X' - A)
``````


== Voir aussi

#nlink(<linear_algebra:3_eigen_singular_values.svd>)[svd];, #nlink(<linear_algebra:3_eigen_singular_values.eig>)[eig];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
