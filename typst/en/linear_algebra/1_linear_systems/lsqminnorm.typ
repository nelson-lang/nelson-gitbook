#import "../nelson_help.typ": *

= lsqminnorm <linear_algebra:1_linear_systems.lsqminnorm>

Minimum norm least-squares solution of a linear system.

== Syntax

- #raw("X = lsqminnorm(A, B)");
- #raw("X = lsqminnorm(A, B, tol)");
- #raw("X = lsqminnorm(..., rankWarn)");

== Input argument

/ A: a single or double matrix (sparse input is converted to full).
/ B: a single or double matrix with as many rows as #strong[A];.
/ tol: rank tolerance. Default: #strong[max(size(A)) \* eps(norm(A, 'fro'))];.
/ rankWarn: #strong['nowarn']; (default) or #strong['warn']; to report a rank deficiency.

== Output argument

/ X: the solution with the smallest norm among the least-squares solutions.

== Description

#strong[X \= lsqminnorm(A, B)]; returns the least-squares solution of #strong[A \* X \= B]; that has the smallest norm, also when #strong[A]; is rank deficient or has more columns than rows.

 The rank is set by a QR factorization with column pivoting: diagonal values of the triangular factor not above #strong[tol]; are dropped. A complete orthogonal decomposition then gives the minimum norm solution.

 With #strong['warn'];, a warning reports the rank when it is lower than #strong[min(size(A))];.


== Example

``````matlab
A = [1 2; 2 4];
b = [1; 2];
x = lsqminnorm(A, b)
norm(x)
``````


== See also

#nlink(<linear_algebra:4_matrix_functions.pagelsqminnorm>)[pagelsqminnorm];, #nlink(<elementary_functions:2_elementary_math.pinv>)[pinv];, #nlink(<linear_algebra:1_linear_systems.lscov>)[lscov];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
