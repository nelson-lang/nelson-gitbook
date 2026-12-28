#import "../nelson_help.typ": *

= pagemrdivide <linear_algebra:4_matrix_functions.pagemrdivide>

Page-wise right matrix division.

== Syntax

- #raw("X = pagemrdivide(B, A)");
- #raw("[X, rcondA] = pagemrdivide(B, A)");

== Input argument

/ B: a single or double N-D array.
/ A: a single or double N-D array with as many columns as #strong[B];.

== Output argument

/ X: the array of solutions: #strong[X(:,:,i) \= B(:,:,i) \/ A(:,:,i)];.
/ rcondA: a 1-by-1-by-pages array of reciprocal condition estimates of the pages of #strong[A];.

== Description

#strong[X \= pagemrdivide(B, A)]; solves #strong[X(:,:,i) \* A(:,:,i) \= B(:,:,i)]; for every page, like #strong[mrdivide];.

 Dimensions beyond the second must be equal or 1: a dimension of size 1 is repeated to match the other input. No warning is shown for badly conditioned pages.


== Example

``````matlab
A = cat(3, [4 1; 2 3], [2 0; 1 5]);
X = pagemrdivide([1 2], A)
``````


== See also

#nlink(<linear_algebra:4_matrix_functions.pagemldivide>)[pagemldivide];, #nlink(<linear_algebra:4_matrix_functions.pagemtimes>)[pagemtimes];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
