#import "../nelson_help.typ": *

= lscov <linear_algebra:1_linear_systems.lscov>

Least-squares solution with known covariance.

== Syntax

- #raw("x = lscov(A, b)");
- #raw("x = lscov(A, b, w)");
- #raw("x = lscov(A, b, V)");
- #raw("x = lscov(A, b, V, alg)");
- #raw("[x, stdx, mse, S] = lscov(...)");

== Input argument

/ A: an m-by-n single or double matrix.
/ b: a single or double matrix with m rows.
/ w: a vector of m nonnegative weights.
/ V: an m-by-m symmetric positive semidefinite covariance matrix.
/ alg: #strong['chol']; (default) or #strong['orth'];.

== Output argument

/ x: the least-squares solution.
/ stdx: estimated standard errors of #strong[x];.
/ mse: mean squared error of the weighted residuals.
/ S: estimated covariance matrix of #strong[x]; (single column #strong[b]; only).

== Description

#strong[x \= lscov(A, b)]; returns the ordinary least-squares solution of #strong[A \* x \= b];.

 #strong[x \= lscov(A, b, w)]; minimizes #strong[sum(w .\* (b - A\*x).^2)];. #strong[x \= lscov(A, b, V)]; minimizes #strong[(b - A\*x)' \* inv(V) \* (b - A\*x)];. When #strong[V]; is singular, the observations with zero variance are fitted exactly.

 #strong[mse]; is the sum of squared weighted residuals divided by the degrees of freedom #strong[m - rank(A)];, or 0 when there are none. #strong[stdx]; and #strong[S]; are scaled by #strong[mse];.

 When #strong[A]; is rank deficient, a warning is shown and dependent coefficients are set to zero. #strong[alg]; is accepted for compatibility: both values use the same factorization.


== Example

``````matlab
A = [1 1; 1 2; 1 3];
b = [1; 2; 2];
[x, stdx, mse] = lscov(A, b)
xw = lscov(A, b, [1; 2; 1])
``````


== See also

#nlink(<linear_algebra:1_linear_systems.lsqminnorm>)[lsqminnorm];, #nlink(<linear_algebra:1_linear_systems.linsolve>)[linsolve];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
