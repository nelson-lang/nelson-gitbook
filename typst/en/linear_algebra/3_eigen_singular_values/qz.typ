#import "../nelson_help.typ": *

= qz <linear_algebra:3_eigen_singular_values.qz>

Generalized Schur decomposition.

== Syntax

- #raw("AA = qz(A, B)");
- #raw("[AA, BB, Q, Z] = qz(A, B)");
- #raw("[AA, BB, Q, Z, V, W] = qz(A, B)");
- #raw("[...] = qz(A, B, 'real')");
- #raw("[...] = qz(A, B, 'complex')");

== Input argument

/ A, B: full square matrices of the same size, double or single.
/ 'real' or 'complex': form of the result.

== Output argument

/ AA, BB: upper triangular matrices; AA has 2-by-2 blocks for complex eigenvalues in the real form.
/ Q, Z: unitary matrices such that Q\*A\*Z \= AA and Q\*B\*Z \= BB.
/ V, W: right and left generalized eigenvectors.

== Description

#strong[qz]; computes the generalized Schur decomposition of two matrices.

 Without option, the result is complex, except when A and B are real and all the eigenvalues are real.

 Use #strong[ordeig]; to get the eigenvalues and #strong[ordqz]; to change their order.


== Example

``````matlab
A = [1 2; 3 4];
B = [2 0; 1 3];
[AA, BB, Q, Z] = qz(A, B)
norm(Q * A * Z - AA)
``````


== See also

#nlink(<linear_algebra:3_eigen_singular_values.ordqz>)[ordqz];, #nlink(<linear_algebra:3_eigen_singular_values.ordeig>)[ordeig];, #nlink(<linear_algebra:3_eigen_singular_values.schur>)[schur];, #nlink(<linear_algebra:3_eigen_singular_values.eig>)[eig];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
