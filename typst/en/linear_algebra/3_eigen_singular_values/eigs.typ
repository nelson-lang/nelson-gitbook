#import "../nelson_help.typ": *

= eigs <linear_algebra:3_eigen_singular_values.eigs>

Selected eigenvalues and eigenvectors of a sparse matrix.

== Syntax

- #raw("d = eigs(A)");
- #raw("d = eigs(A, k)");
- #raw("d = eigs(A, k, which)");
- #raw("d = eigs(A, k, sigma)");
- #raw("d = eigs(A, k, sigma, Name, Value)");
- #raw("[V, D] = eigs(...)");
- #raw("[V, D, flag] = eigs(...)");

== Input argument

/ A: a sparse double, single, complex double, or complex single square matrix.
/ k: a positive integer smaller than the matrix dimension. Default is 6.
/ which: a string selecting eigenvalues: 'lm', 'sm', 'lr', 'sr', 'li', 'si', 'la', or 'sa'.
/ sigma: a finite scalar. Eigenvalues nearest to sigma are computed by shift-invert mode. Complex sigma values are supported for complex sparse matrices.
/ Name, Value: optional name-value pairs, case-insensitive: 'StartVector' (nonzero finite vector of length size(A, 1) used as the initial ARPACK residual vector, random by default; it must be real when #strong[A]; is real, and a single precision vector selects the single precision default tolerance), 'Tolerance' (convergence tolerance of ARPACK, positive real scalar, default 1e-14, or 1e-6 for single precision inputs), 'MaxIterations' (positive integer, maximum number of ARPACK restart iterations, default 300), and 'SubspaceDimension' (number of Lanczos\/Arnoldi basis vectors, default max(2\*k, 20) limited to the matrix dimension; it must be at least k + 1 for real symmetric matrices, k + 2 otherwise, and at most the matrix dimension).

== Output argument

/ d: selected eigenvalues returned as a dense column vector.
/ V: dense matrix whose columns are the selected eigenvectors.
/ D: dense diagonal matrix containing the selected eigenvalues.
/ flag: 0 when all requested eigenvalues converged, 1 otherwise.

== Description

#strong[eigs]; computes a subset of eigenvalues and, optionally, the corresponding eigenvectors of a sparse floating-point square matrix.

 For a matrix #strong[A];, the returned eigenpairs satisfy:

 #latex("A\\mathbf{v} = \\lambda\\mathbf{v}"); #strong[eigs(A, k, which)]; selects eigenvalues by magnitude, real part, or imaginary part. The values 'la' and 'sa' are accepted as aliases for largest and smallest algebraic values on symmetric real matrices.

 #strong[eigs(A, k, sigma)]; selects eigenvalues nearest to the scalar #strong[sigma];.

 When ARPACK reaches its iteration limit before all requested eigenvalues converge, #strong[eigs]; returns the converged ones and sets the others (and their eigenvectors) to NaN. Without the #strong[flag]; output, a warning #strong[Nelson:eigs:notAllConverged]; reports how many converged.

 Increasing #strong[MaxIterations]; or #strong[SubspaceDimension]; usually helps #strong[eigs]; converge; a larger subspace needs more memory per iteration. A larger #strong[Tolerance]; converges in fewer iterations but returns less accurate values. A fixed #strong[StartVector]; makes the results reproducible, and a vector close to the wanted eigenvectors speeds up convergence. Name-value pairs can follow #strong[A];, #strong[k]; or #strong[sigma];, for example #strong[eigs(A, 3, 'SubspaceDimension', 40)];. The options only apply to the ARPACK backend and are ignored by the dense fallback.

 When the optional ARPACK backend is not available, #strong[eigs]; uses a dense fallback for small sparse matrices. Larger sparse matrices still require ARPACK to avoid excessive memory use.

 Sparse single and sparse single-complex inputs are accepted. The selected eigenproblem is computed through the double-precision sparse backend, and dense outputs are converted back to single or single-complex when applicable.


== Examples

``````matlab
A = sparse([4 1 0; 1 3 0; 0 0 2]);
d = eigs(A, 2)
[V, D] = eigs(A, 2)

``````

``````matlab
A = sparse(diag([1 2 4 8 16]));
d = eigs(A, 2, 3.5)

``````

``````matlab
A = sparse(diag([1 + 1i, 2 - 1i, 4 + 2i]));
d = eigs(A, 2, 2 + 0.5i)

``````

``````matlab
A = sparse(single(diag([1 + 1i, 2 - 1i, 4 + 2i])));
d = eigs(A, 2)

``````

``````matlab
A = sparse(diag(1:1000));
[V, D, flag] = eigs(A, 3, 'MaxIterations', 1);
diag(D)
flag
[V, D, flag] = eigs(A, 3, 'SubspaceDimension', 40, 'MaxIterations', 500);
diag(D)
flag

``````


== See also

#nlink(<linear_algebra:3_eigen_singular_values.eig>)[eig];, #nlink(<linear_algebra:3_eigen_singular_values.svds>)[svds];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [dense fallback added for small sparse matrices when ARPACK is unavailable.],
  [2.0.0], [sparse single and sparse single-complex inputs supported through the sparse double-precision backend.],
  [2.0.0], [flag output added. Eigenvalues that did not converge are returned as NaN with a warning instead of an error.],
  [2.0.0], ['StartVector', 'Tolerance', 'MaxIterations' and 'SubspaceDimension' name-value options added.],
)

// Author: Allan CORNET
