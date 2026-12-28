#import "../nelson_help.typ": *

= chol <linear_algebra:2_decompositions.chol>

Cholesky factorization.

== Syntax

- #raw("F = chol(A)");
- #raw("F = chol(A, triangle)");
- #raw("[F, p] = chol(...)");

== Input argument

/ A: a matrix: square symmetric positive definite or Hermitian positive definite, dense or sparse.
/ triangle: a character vector or string: 'upper' (default) or 'lower', in any case and possibly shortened.

== Output argument

/ F: Cholesky factor.

== Description

#strong[F \= chol(A)]; factorizes symmetric positive definite matrix#strong[A]; into an upper triangular F that satisfies #strong[A \= F' \* F];.

 Sparse double, single, complex double, and complex single matrices are supported. Sparse factors keep sparse storage and keep the input numeric class where applicable.

 #strong[\[F, p\] \= chol(A)]; does not raise an error when the factorization fails: #strong[p]; is the index of the first failing pivot (0 on success) and #strong[F]; holds the factor of the first #strong[p]; - 1 rows and columns. For a sparse #strong[A];, #strong[F]; keeps all its columns: it has #strong[p]; - 1 rows (columns with 'lower'), except a real tridiagonal matrix with all its sub and super diagonal entries, whose factor stays square with zero rows from #strong[p]; on.

 A diagonal entry of a complex #strong[A]; with a nonzero imaginary part fails like a non positive pivot.

 #strong[F \= chol(A, 'lower')]; uses the lower triangle of #strong[A]; and returns a lower triangular F that satisfies #strong[A \= F \* F'];.


== Examples

``````matlab
A = [10 0 10; 0 20 0; 10 0 30];
F = chol(A)

``````

Sparse complex single Cholesky factorization.

``````matlab
A = sparse(single([4 1i; -1i 3]));
R = chol(A)
``````


== See also

#nlink(<linear_algebra:1_linear_systems.det>)[det];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [added sparse single and complex single factorization support],
  [2.0.0], [added triangle option 'upper' or 'lower'],
)

// Author: Allan CORNET
