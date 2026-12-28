#import "../nelson_help.typ": *

= pagemldivide <linear_algebra:4_matrix_functions.pagemldivide>

Page-wise left matrix division.

== Syntax

- #raw("X = pagemldivide(A, B)");
- #raw("[X, rcondA] = pagemldivide(A, B)");

== Input argument

/ A: a single or double N-D array: each page #strong[A(:,:,i)]; is a matrix.
/ B: a single or double N-D array with as many rows as #strong[A];.

== Output argument

/ X: the array of solutions: #strong[X(:,:,i) \= A(:,:,i) \\ B(:,:,i)];.
/ rcondA: a 1-by-1-by-pages array of reciprocal condition estimates of the pages of #strong[A];.

== Description

#strong[X \= pagemldivide(A, B)]; solves #strong[A(:,:,i) \* X(:,:,i) \= B(:,:,i)]; for every page. Square pages are solved directly and rectangular pages in the least-squares sense, like #strong[mldivide];.

 Dimensions beyond the second must be equal or 1: a dimension of size 1 is repeated to match the other input.

 No warning is shown for badly conditioned pages: request #strong[rcondA]; to check them. For a rectangular page it is the estimate for its triangular QR factor.


== Example

``````matlab
A = cat(3, [4 1; 2 3], [2 0; 1 5]);
B = cat(3, [1; 2], [3; 4]);
X = pagemldivide(A, B)
``````


== See also

#nlink(<linear_algebra:4_matrix_functions.pagemrdivide>)[pagemrdivide];, #nlink(<linear_algebra:4_matrix_functions.pagemtimes>)[pagemtimes];, #nlink(<linear_algebra:4_matrix_functions.pageinv>)[pageinv];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
