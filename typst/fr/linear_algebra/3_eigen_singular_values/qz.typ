#import "../nelson_help.typ": *

= qz <linear_algebra:3_eigen_singular_values.qz>

Décomposition de Schur généralisée.

== Syntaxe

- #raw("AA = qz(A, B)");
- #raw("[AA, BB, Q, Z] = qz(A, B)");
- #raw("[AA, BB, Q, Z, V, W] = qz(A, B)");
- #raw("[...] = qz(A, B, 'real')");
- #raw("[...] = qz(A, B, 'complex')");

== Argument d'entrée

/ A, B: matrices carrées pleines de même taille, double ou single.
/ 'real' ou 'complex': forme du résultat.

== Argument de sortie

/ AA, BB: matrices triangulaires supérieures ; AA a des blocs 2x2 pour les valeurs propres complexes dans la forme réelle.
/ Q, Z: matrices unitaires telles que Q\*A\*Z \= AA et Q\*B\*Z \= BB.
/ V, W: vecteurs propres généralisés à droite et à gauche.

== Description

#strong[qz]; calcule la décomposition de Schur généralisée de deux matrices.

 Sans option, le résultat est complexe, sauf si A et B sont réelles et que toutes les valeurs propres sont réelles.

 #strong[ordeig]; donne les valeurs propres et #strong[ordqz]; change leur ordre.


== Exemple

``````matlab
A = [1 2; 3 4];
B = [2 0; 1 3];
[AA, BB, Q, Z] = qz(A, B)
norm(Q * A * Z - AA)
``````


== Voir aussi

#nlink(<linear_algebra:3_eigen_singular_values.ordqz>)[ordqz];, #nlink(<linear_algebra:3_eigen_singular_values.ordeig>)[ordeig];, #nlink(<linear_algebra:3_eigen_singular_values.schur>)[schur];, #nlink(<linear_algebra:3_eigen_singular_values.eig>)[eig];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
