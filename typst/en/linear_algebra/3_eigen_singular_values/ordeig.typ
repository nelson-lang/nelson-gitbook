#import "../nelson_help.typ": *

= ordeig <linear_algebra:3_eigen_singular_values.ordeig>

Eigenvalues of a matrix in Schur form.

== Syntax

- #raw("E = ordeig(T)");
- #raw("E = ordeig(AA, BB)");

== Input argument

/ T: matrix in Schur form.
/ AA, BB: matrices in generalized Schur form.

== Output argument

/ E: column vector of the eigenvalues, in their order along the diagonal.

== Description

#strong[ordeig]; returns the eigenvalues in the order of the diagonal blocks, as expected by #strong[ordschur]; and #strong[ordqz];.


== Example

``````matlab
T = schur([1 2; 3 4]);
ordeig(T)
``````


== See also

#nlink(<linear_algebra:3_eigen_singular_values.schur>)[schur];, #nlink(<linear_algebra:3_eigen_singular_values.qz>)[qz];, #nlink(<linear_algebra:3_eigen_singular_values.ordschur>)[ordschur];, #nlink(<linear_algebra:3_eigen_singular_values.ordqz>)[ordqz];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
