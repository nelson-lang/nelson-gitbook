#import "../nelson_help.typ": *

= decomposition <linear_algebra:2_decompositions.decomposition>

Matrix decomposition to solve several linear systems.

== Syntax

- #raw("D = decomposition(A)");
- #raw("D = decomposition(A, type)");
- #raw("D = decomposition(A, type, 'upper')");
- #raw("D = decomposition(A, type, 'lower')");
- #raw("D = decomposition(..., 'CheckCondition', tf)");

== Input argument

/ A: matrix, double or single.
/ type: 'auto' (default), 'lu', 'qr', 'chol', 'triangular' or 'diagonal'.
/ 'upper' or 'lower': part of A to use with 'chol' or 'triangular'.
/ tf: false to skip the warning on ill-conditioned matrices.

== Output argument

/ D: decomposition object.

== Description

#strong[decomposition]; factorizes A once. D\\b and b\/D then reuse the factors, which is faster than A\\b with many right-hand sides.

 D', -D, D\*c and D\/c with a scalar c are supported. #strong[isIllConditioned]; and #strong[rcond]; give the conditioning, and #strong[rank]; the rank of a 'qr' decomposition.


== Example

``````matlab
A = [4 1; 2 3];
D = decomposition(A);
x = D \ [1; 2]
y = D \ [3; 4]
D.Type
``````


== See also

#nlink(<linear_algebra:2_decompositions.lu>)[lu];, #nlink(<linear_algebra:2_decompositions.chol>)[chol];, #nlink(<linear_algebra:2_decompositions.qr>)[qr];, #nlink(<linear_algebra:1_linear_systems.linsolve>)[linsolve];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
