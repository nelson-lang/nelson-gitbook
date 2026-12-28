#import "../nelson_help.typ": *

= pagelsqminnorm <linear_algebra:4_matrix_functions.pagelsqminnorm>

Page-wise minimum norm least-squares solution.

== Syntax

- #raw("X = pagelsqminnorm(A, B)");
- #raw("X = pagelsqminnorm(A, B, tol)");
- #raw("X = pagelsqminnorm(..., rankWarn)");

== Input argument

/ A: a single or double N-D array.
/ B: a single or double N-D array with as many rows as #strong[A];.
/ tol: rank tolerance, see #strong[lsqminnorm];.
/ rankWarn: #strong['nowarn']; (default) or #strong['warn'];.

== Output argument

/ X: the array of solutions: #strong[X(:,:,i) \= lsqminnorm(A(:,:,i), B(:,:,i))];.

== Description

#strong[X \= pagelsqminnorm(A, B)]; applies #strong[lsqminnorm]; to every page. Dimensions beyond the second must be equal or 1: a dimension of size 1 is repeated to match the other input.


== Example

``````matlab
X = pagelsqminnorm(cat(3, [1 2; 2 4], [1 0; 0 2]), cat(3, [1; 2], [1; 1]))
``````


== See also

#nlink(<linear_algebra:1_linear_systems.lsqminnorm>)[lsqminnorm];, #nlink(<linear_algebra:4_matrix_functions.pagemldivide>)[pagemldivide];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
