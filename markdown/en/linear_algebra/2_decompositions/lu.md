# lu

LU matrix factorization.

## 📝 Syntax

- [L, U] = lu(A)
- [L, U, P] = lu(A)
- Y = lu(A)
- [L, U, p] = lu(A, outputForm)
- [L, U, P, Q] = lu(S)
- [L, U, P, Q, D] = lu(S)
- [L, U, P] = lu(S, thresh)
- [L, U, P, Q] = lu(S, thresh, outputForm)

## 📥 Input argument

- A - a matrix (square or rectangular): single or double, real or complex, dense or sparse.
- outputForm - a character vector or string: 'matrix' (default) or 'vector'. Any leading part of either word is accepted, in any case.
- S - a sparse matrix: single or double, real or complex.
- thresh - pivot threshold between 0 and 1: a scalar with three outputs or fewer (default 1), a scalar or a vector of two elements with four or five outputs (default [0.1, 0.001]).

## 📤 Output argument

- L - Lower triangular factor: matrix (same type A)
- U - Upper triangular factor: matrix (same type A).
- P - Row permutation: real matrix (same precision as A), or row vector of double when outputForm is 'vector'.
- Q - Column permutation: real sparse matrix (same precision as S), or row vector of double when outputForm is 'vector'.
- D - Row scaling: real sparse diagonal matrix (same precision as S).

## 📄 Description


<b>[L, U] = lu(A)</b> function decomposes a full matrix<b>A</b> into two matrices: an upper triangular matrix<b>U</b> and a permuted lower triangular matrix <b>L</b>. 

This factorization satisfies the equation <b>A = L \* U</b>. 

<b>[L, U, P] = lu(A)</b> function, when used with three output arguments, provides a permutation matrix<b>P</b> in addition to the unit lower triangular matrix<b>L</b> and the upper triangular matrix <b>U</b>. 

This factorization is expressed as <b>A = P'LU</b>, where <b>L</b> is unit lower triangular, and <b>U</b> is upper triangular. 

Sparse double, single, complex double, and complex single matrices are supported. Sparse factors keep sparse storage and keep the input numeric class where applicable. 

With <b>outputForm</b> set to <b>'vector'</b>, <b>P</b> is returned as a row vector <b>p</b> of row indices such that <b>A(p, :) = L \* U</b>. 

<b>[L, U, P, Q] = lu(S)</b> for a sparse matrix <b>S</b> also returns a column permutation <b>Q</b> chosen to keep <b>L</b> and <b>U</b> sparse, with <b>P \* S \* Q = L \* U</b>. 

<b>[L, U, P, Q, D] = lu(S)</b> also returns a diagonal scaling matrix <b>D</b> with <b>P \* (D \\ S) \* Q = L \* U</b>. Each diagonal entry of <b>D</b> is the sum of the absolute values (\|real part\| + \|imaginary part\|) of a row of <b>S</b>, or 1 for an empty row. 

<b>thresh</b> controls pivoting for sparse matrices. With three outputs or fewer, the current row stays as pivot when its magnitude is at least <b>thresh</b> times the largest candidate; 1 gives partial pivoting. With four or five outputs, <b>thresh(1)</b> is the pivot tolerance among rows and <b>thresh(2)</b> the tolerance used to keep a diagonal pivot. Lower values favour sparsity over numerical stability. 

With <b>outputForm</b> set to <b>'vector'</b>, <b>Q</b> is also returned as a row vector <b>q</b> such that <b>S(p, q) = L \* U</b>. 

For a sparse matrix, a column without a usable pivot gives a zero on the diagonal of <b>U</b>; no error is raised. 

<b>NaN</b> and <b>Inf</b> values are accepted and spread through the factors. The pivot is the first entry of largest magnitude in its column, so a <b>NaN</b> becomes a pivot only when it is the first candidate. 

For a sparse <b>A</b> with three outputs or fewer, a <b>NaN</b> candidate is always the pivot, the one with the lowest row index first. With four or five outputs, a <b>NaN</b> in the column makes the pivot threshold test fail for every row, and the pivot is the diagonal entry or the row with the fewest entries. 

Dense matrices with at most 16 rows and columns (8 for complex data) are factored by an unblocked algorithm that rounds every operation in a fixed order, without fused multiply-add, so the factors are the same on every platform. Larger matrices use LAPACK.

## Used function(s)

LAPACK dgetrf, LAPACK sgetrf, LAPACK zgetrf, LAPACK cgetrf

## 💡 Examples



```matlab
A = magic(5)
[L, U] = lu(A)
L * U

```


```matlab
A = magic(5)
[L, U, P] = lu(A);
subplot(1, 2, 1)
spy(L)
title('L factor')
subplot(1, 2, 2)
spy(U)
title('U factor')

```
<img src="lu.svg" align="middle"/>
Sparse single LU factorization.

```matlab
A = sparse(single([4 1; 2 3]));
[L, U, P] = lu(A)
```
Row permutation as a vector.

```matlab
A = [2 1 0; 4 3 1; 1 5 9];
[L, U, p] = lu(A, 'vector')
A(p, :) - L * U
```
Sparse factorization with a column permutation and a row scaling.

```matlab
S = sparse([4 1 0 0; 1 5 2 0; 0 2 6 3; 1 0 3 7]);
[L, U, P, Q, D] = lu(S);
norm(full(P * (D \ S) * Q - L * U), 1)
[L, U, p, q] = lu(S, 'vector');
norm(full(S(p, q) - L * U), 1)
```


## 🔗 See also

[cond](../../linear_algebra/5_matrix_properties/cond.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.1.0   | initial version |
| 2.0.0   | added sparse single and complex single factorization support |
| 2.0.0   | added outputForm 'matrix' or 'vector' |
| 2.0.0   | added four and five outputs and the pivot threshold for sparse matrices |

<!--
## 👤 Author

Allan CORNET
-->
