#import "../nelson_help.typ": *

= gsvd <linear_algebra:3_eigen_singular_values.gsvd>

Generalized singular value decomposition.

== Syntax

- #raw("sigma = gsvd(A, B)");
- #raw("[U, V, X, C, S] = gsvd(A, B)");
- #raw("[U, V, X, C, S] = gsvd(A, B, 'econ')");

== Input argument

/ A: an m-by-p single or double matrix.
/ B: an n-by-p single or double matrix.
/ 0 or 'econ': economy-size #strong[U];, #strong[V];, #strong[C]; and #strong[S];.

== Output argument

/ sigma: generalized singular values #strong[sqrt(diag(C'\*C) .\/ diag(S'\*S))]; in increasing order.
/ U, V: unitary matrices.
/ X: a p-by-q matrix, q being the rank of #strong[\[A; B\]];.
/ C, S: nonnegative diagonal matrices with #strong[C'\*C + S'\*S \= eye(q)];.

== Description

#strong[\[U, V, X, C, S\] \= gsvd(A, B)]; returns #strong[A \= U\*C\*X']; and #strong[B \= V\*S\*X'];. The diagonal of #strong[C]; increases and the diagonal of #strong[S]; decreases.

 When #strong[m \< q];, the nonzero values of #strong[C]; are on the diagonal that starts at column #strong[q - m + 1];; the values of #strong[S]; are always on its main diagonal.

 #strong[sigma \= gsvd(A, B)]; returns the generalized singular values; a zero value of #strong[S]; gives #strong[Inf];.

 The decomposition comes from a column-pivoted QR factorization of #strong[\[A; B\]];, which sets #strong[q];, followed by a cosine-sine decomposition of its orthogonal factor.


== Example

``````matlab
A = [1 2; 3 4; 5 6; 7 8];
B = [1 0; 1 1];
sigma = gsvd(A, B)
[U, V, X, C, S] = gsvd(A, B);
norm(U * C * X' - A)
``````


== See also

#nlink(<linear_algebra:3_eigen_singular_values.svd>)[svd];, #nlink(<linear_algebra:3_eigen_singular_values.eig>)[eig];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
