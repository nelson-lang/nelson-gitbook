# svds

Selected singular values and singular vectors of a sparse matrix.

## 📝 Syntax

- s = svds(A)
- s = svds(A, k)
- s = svds(A, k, which)
- s = svds(A, k, sigma)
- s = svds(A, k, sigma, Name, Value)
- [U, S, V, flag] = svds(...)

## 📥 Input argument

- A - a full or sparse double, single, complex double, or complex single matrix.
- k - a nonnegative integer. Default is min(6, min(size(A))); larger values are reduced to min(size(A)).
- which - a string: 'largest' or 'lm' for largest singular values, 'smallest' or 'sm' for smallest singular values.
- sigma - a real scalar: the singular values closest to <b>sigma</b> are returned.
- Name, Value - optional name-value pairs, case-insensitive: 'LeftStartVector' (nonzero finite vector of length size(A, 1)) and 'RightStartVector' (nonzero finite vector of length size(A, 2)), initial vectors of the iteration, random by default; they must be real when <b>A</b> is real, and a single precision vector selects the single precision default tolerance. 'Tolerance' (convergence tolerance of ARPACK, nonnegative real scalar, default 1e-10, or 1e-5 for single precision inputs; 0 selects the machine precision), 'MaxIterations' (positive integer, maximum number of ARPACK restart iterations, default 100), and 'SubspaceDimension' (number of Lanczos basis vectors, default max(3\*k, 15) limited to min(size(A)); it must be between k + 2 and min(size(A))).

## 📤 Output argument

- s - selected singular values returned as a dense column vector in decreasing order.
- U - dense matrix whose columns are the selected left singular vectors.
- S - dense diagonal matrix containing the selected singular values.
- V - dense matrix whose columns are the selected right singular vectors.
- flag - 0 when all requested singular values converged, 1 otherwise.

## 📄 Description


<b>svds</b> computes selected singular values and, optionally, the corresponding singular vectors of a sparse floating-point matrix. 

For a matrix <b>A</b>, the returned factors satisfy: 
$$A V = U S$$
 

Tall matrices use the smaller normal problem when possible, and wide matrices use the corresponding transposed normal problem. 

When the optional ARPACK backend is not available, <b>svds</b> uses a dense fallback for small sparse matrices. Larger sparse matrices still require ARPACK to avoid excessive memory use. 

When ARPACK reaches its iteration limit before all requested singular values converge, <b>svds</b> returns the converged ones and sets the others (and their singular vectors) to NaN. Without the <b>flag</b> output, a warning <b>Nelson:svds:notAllConverged</b> reports how many converged. 

Increasing <b>MaxIterations</b> or <b>SubspaceDimension</b> usually helps <b>svds</b> converge; a larger subspace needs more memory per iteration. A larger <b>Tolerance</b> converges in fewer iterations but returns less accurate values. For a matrix with at least as many rows as columns, <b>RightStartVector</b> is used, otherwise <b>LeftStartVector</b>; when only the other one is given, it is multiplied by <b>A</b> (or its conjugate transpose) to get a start vector. Fixed start vectors make the results reproducible. Name-value pairs can follow <b>A</b>, <b>k</b> or <b>sigma</b>. The options are always checked, but only the ARPACK backend uses them: full matrices and the dense decompositions ignore them. 

Sparse single and sparse single-complex inputs are accepted. The selected singular-value problem is computed through the double-precision sparse backend, and dense outputs are converted back to single or single-complex when applicable. 

Full matrices are decomposed directly. Sparse matrices use the iterative solver when <b>k</b> is smaller than the smaller dimension, and the dense decomposition otherwise. 

With 'smallest' or a numeric <b>sigma</b>, the selected singular values are still returned in decreasing order.

## 💡 Examples



```matlab
A = sparse([1 0 0; 0 2 0; 3 0 0; 0 4 0; 0 0 5]);
s = svds(A, 2)
[U, S, V] = svds(A, 2, 'smallest')

```


```matlab
A = sparse([1 + 1i 0 0; 0 2i 0; 3 0 0; 0 4 0; 0 0 5i]);
s = svds(A, 2)

```


```matlab
A = sparse(single([1 + 1i 0 0; 0 2i 0; 3 0 0; 0 4 0; 0 0 5i]));
s = svds(A, 2)

```


```matlab
A = sparse(diag(1:1000));
[U, S, V, flag] = svds(A, 3, 'MaxIterations', 1);
diag(S)
flag
[U, S, V, flag] = svds(A, 3, 'SubspaceDimension', 40, 'MaxIterations', 500);
diag(S)
flag

```


## 🔗 See also

[svd](../../linear_algebra/3_eigen_singular_values/svd.md), [eigs](../../linear_algebra/3_eigen_singular_values/eigs.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | dense fallback added for small sparse matrices when ARPACK is unavailable. |
| 2.0.0   | sparse single and sparse single-complex inputs supported through the sparse double-precision backend. |
| 2.0.0   | full matrices, numeric sigma, flag output and k up to min(size(A)) supported. |
| 2.0.0   | singular values that did not converge are returned as NaN with a warning instead of an error. |
| 2.0.0   | 'LeftStartVector', 'RightStartVector', 'Tolerance', 'MaxIterations' and 'SubspaceDimension' name-value options added. |

<!--
## 👤 Author

Allan CORNET
-->
