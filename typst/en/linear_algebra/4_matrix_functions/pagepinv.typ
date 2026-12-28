#import "../nelson_help.typ": *

= pagepinv <linear_algebra:4_matrix_functions.pagepinv>

Page-wise pseudoinverse.

== Syntax

- #raw("Y = pagepinv(X)");
- #raw("Y = pagepinv(X, tol)");

== Input argument

/ X: a single or double N-D array.
/ tol: singular value tolerance used for every page.

== Output argument

/ Y: the array of pseudoinverses: #strong[Y(:,:,i) \= pinv(X(:,:,i))];.

== Description

#strong[Y \= pagepinv(X)]; returns the Moore-Penrose pseudoinverse of every page of #strong[X];. An m-by-n page gives an n-by-m page.

 #strong[Y \= pagepinv(X, tol)]; treats singular values below #strong[tol]; as zero. By default each page uses the tolerance of #strong[pinv];.


== Example

``````matlab
Y = pagepinv(cat(3, [1 2; 2 4], [1 0; 0 2]))
``````


== See also

#nlink(<elementary_functions:2_elementary_math.pinv>)[pinv];, #nlink(<linear_algebra:4_matrix_functions.pageinv>)[pageinv];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
