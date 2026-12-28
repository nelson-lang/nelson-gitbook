#import "../nelson_help.typ": *

= tfqmr <linear_algebra:6_iterative_solvers.tfqmr>

Transpose-free quasi-minimal residual method.

== Syntax

- #raw("x = tfqmr(A, b)");
- #raw("x = tfqmr(A, b, tol, maxit, M1, M2, x0)");
- #raw("[x, flag, relres, iter, resvec] = tfqmr(...)");

== Input argument

/ A: a square matrix (full or sparse) or a function handle returning #strong[A\*x];.
/ b: right-hand side column vector.
/ tol: relative residual tolerance. Default: 1e-6.
/ maxit: maximum number of iterations. Default: #strong[min(n, 20)];.
/ M1, M2: preconditioners (matrices or function handles returning #strong[M\\x];); the system is preconditioned on the right by #strong[M \= M1\*M2];.
/ x0: initial guess. Default: zeros.

== Output argument

/ x: the solution, or the iterate with the smallest residual when the method did not converge.
/ flag: 0: converged, 1: #strong[maxit]; reached, 4: breakdown.
/ relres: relative residual #strong[norm(b - A\*x) \/ norm(b)];.
/ iter: iteration number of #strong[x];.
/ resvec: residual norm at every half iteration, starting with #strong[norm(b - A\*x0)];.

== Description

#strong[x \= tfqmr(A, b)]; solves the square system #strong[A\*x \= b]; with the transpose-free quasi-minimal residual method. It needs only products with #strong[A];, never with its transpose.

 Each iteration has two half steps; the true residual is checked at every half step and stored in #strong[resvec];. Inputs may be gpuArray values.


== Example

``````matlab
n = 20;
e = ones(n, 1);
A = spdiags([-e, 2.5 * e, -0.5 * e], -1:1, n, n);
b = (1:n).';
[x, flag, relres, iter] = tfqmr(A, b, 1e-8, 30)
``````


== See also

#nlink(<linear_algebra:6_iterative_solvers.qmr>)[qmr];, #nlink(<linear_algebra:6_iterative_solvers.bicgstab>)[bicgstab];, #nlink(<linear_algebra:6_iterative_solvers.gmres>)[gmres];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
