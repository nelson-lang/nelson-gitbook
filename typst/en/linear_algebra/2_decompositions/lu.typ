#import "../nelson_help.typ": *

= lu <linear_algebra:2_decompositions.lu>

LU matrix factorization.

== Syntax

- #raw("[L, U] = lu(A)");
- #raw("[L, U, P] = lu(A)");
- #raw("Y = lu(A)");
- #raw("[L, U, p] = lu(A, outputForm)");
- #raw("[L, U, P, Q] = lu(S)");
- #raw("[L, U, P, Q, D] = lu(S)");
- #raw("[L, U, P] = lu(S, thresh)");
- #raw("[L, U, P, Q] = lu(S, thresh, outputForm)");

== Input argument

/ A: a matrix (square or rectangular): single or double, real or complex, dense or sparse.
/ outputForm: a character vector or string: 'matrix' (default) or 'vector'. Any leading part of either word is accepted, in any case.
/ S: a sparse matrix: single or double, real or complex.
/ thresh: pivot threshold between 0 and 1: a scalar with three outputs or fewer (default 1), a scalar or a vector of two elements with four or five outputs (default \[0.1, 0.001\]).

== Output argument

/ L: Lower triangular factor: matrix (same type A)
/ U: Upper triangular factor: matrix (same type A).
/ P: Row permutation: real matrix (same precision as A), or row vector of double when outputForm is 'vector'.
/ Q: Column permutation: real sparse matrix (same precision as S), or row vector of double when outputForm is 'vector'.
/ D: Row scaling: real sparse diagonal matrix (same precision as S).

== Description

#strong[\[L, U\] \= lu(A)]; function decomposes a full matrix#strong[A]; into two matrices: an upper triangular matrix#strong[U]; and a permuted lower triangular matrix #strong[L];.

 This factorization satisfies the equation #strong[A \= L \* U];.

 #strong[\[L, U, P\] \= lu(A)]; function, when used with three output arguments, provides a permutation matrix#strong[P]; in addition to the unit lower triangular matrix#strong[L]; and the upper triangular matrix #strong[U];.

 This factorization is expressed as #strong[A \= P'LU];, where #strong[L]; is unit lower triangular, and #strong[U]; is upper triangular.

 Sparse double, single, complex double, and complex single matrices are supported. Sparse factors keep sparse storage and keep the input numeric class where applicable.

 With #strong[outputForm]; set to #strong['vector'];, #strong[P]; is returned as a row vector #strong[p]; of row indices such that #strong[A(p, :) \= L \* U];.

 #strong[\[L, U, P, Q\] \= lu(S)]; for a sparse matrix #strong[S]; also returns a column permutation #strong[Q]; chosen to keep #strong[L]; and #strong[U]; sparse, with #strong[P \* S \* Q \= L \* U];.

 #strong[\[L, U, P, Q, D\] \= lu(S)]; also returns a diagonal scaling matrix #strong[D]; with #strong[P \* (D \\ S) \* Q \= L \* U];. Each diagonal entry of #strong[D]; is the sum of the absolute values (|real part| + |imaginary part|) of a row of #strong[S];, or 1 for an empty row.

 #strong[thresh]; controls pivoting for sparse matrices. With three outputs or fewer, the current row stays as pivot when its magnitude is at least #strong[thresh]; times the largest candidate; 1 gives partial pivoting. With four or five outputs, #strong[thresh(1)]; is the pivot tolerance among rows and #strong[thresh(2)]; the tolerance used to keep a diagonal pivot. Lower values favour sparsity over numerical stability.

 With #strong[outputForm]; set to #strong['vector'];, #strong[Q]; is also returned as a row vector #strong[q]; such that #strong[S(p, q) \= L \* U];.

 For a sparse matrix, a column without a usable pivot gives a zero on the diagonal of #strong[U];; no error is raised.

 #strong[NaN]; and #strong[Inf]; values are accepted and spread through the factors. The pivot is the first entry of largest magnitude in its column, so a #strong[NaN]; becomes a pivot only when it is the first candidate.

 For a sparse #strong[A]; with three outputs or fewer, a #strong[NaN]; candidate is always the pivot, the one with the lowest row index first. With four or five outputs, a #strong[NaN]; in the column makes the pivot threshold test fail for every row, and the pivot is the diagonal entry or the row with the fewest entries.

 Dense matrices with at most 16 rows and columns (8 for complex data) are factored by an unblocked algorithm that rounds every operation in a fixed order, without fused multiply-add, so the factors are the same on every platform. Larger matrices use LAPACK.


== Used function(s)

LAPACK dgetrf, LAPACK sgetrf, LAPACK zgetrf, LAPACK cgetrf

== Examples

``````matlab
A = magic(5)
[L, U] = lu(A)
L * U

``````

``````matlab
A = magic(5)
[L, U, P] = lu(A);
subplot(1, 2, 1)
spy(L)
title('L factor')
subplot(1, 2, 2)
spy(U)
title('U factor')

``````


#align(center)[#image("lu.svg")]
Sparse single LU factorization.

``````matlab
A = sparse(single([4 1; 2 3]));
[L, U, P] = lu(A)
``````

Row permutation as a vector.

``````matlab
A = [2 1 0; 4 3 1; 1 5 9];
[L, U, p] = lu(A, 'vector')
A(p, :) - L * U
``````

Sparse factorization with a column permutation and a row scaling.

``````matlab
S = sparse([4 1 0 0; 1 5 2 0; 0 2 6 3; 1 0 3 7]);
[L, U, P, Q, D] = lu(S);
norm(full(P * (D \ S) * Q - L * U), 1)
[L, U, p, q] = lu(S, 'vector');
norm(full(S(p, q) - L * U), 1)
``````


== See also

#nlink(<linear_algebra:5_matrix_properties.cond>)[cond];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.1.0], [initial version],
  [2.0.0], [added sparse single and complex single factorization support],
  [2.0.0], [added outputForm 'matrix' or 'vector'],
  [2.0.0], [added four and five outputs and the pivot threshold for sparse matrices],
)

// Author: Allan CORNET
