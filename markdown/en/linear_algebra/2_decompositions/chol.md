# chol

Cholesky factorization.

## 📝 Syntax

- F = chol(A)
- F = chol(A, triangle)
- [F, p] = chol(...)

## 📥 Input argument

- A - a matrix: square symmetric positive definite or Hermitian positive definite, dense or sparse.
- triangle - a character vector or string: 'upper' (default) or 'lower', in any case and possibly shortened.

## 📤 Output argument

- F - Cholesky factor.

## 📄 Description


<b>F = chol(A)</b> factorizes symmetric positive definite matrix<b>A</b> into an upper triangular F that satisfies <b>A = F' \* F</b>. 

Sparse double, single, complex double, and complex single matrices are supported. Sparse factors keep sparse storage and keep the input numeric class where applicable. 

<b>[F, p] = chol(A)</b> does not raise an error when the factorization fails: <b>p</b> is the index of the first failing pivot (0 on success) and <b>F</b> holds the factor of the first <b>p</b> - 1 rows and columns. For a sparse <b>A</b>, <b>F</b> keeps all its columns: it has <b>p</b> - 1 rows (columns with 'lower'), except a real tridiagonal matrix with all its sub and super diagonal entries, whose factor stays square with zero rows from <b>p</b> on. 

A diagonal entry of a complex <b>A</b> with a nonzero imaginary part fails like a non positive pivot. 

<b>F = chol(A, 'lower')</b> uses the lower triangle of <b>A</b> and returns a lower triangular F that satisfies <b>A = F \* F'</b>.

## 💡 Examples



```matlab
A = [10 0 10; 0 20 0; 10 0 30];
F = chol(A)

```
Sparse complex single Cholesky factorization.

```matlab
A = sparse(single([4 1i; -1i 3]));
R = chol(A)
```


## 🔗 See also

[det](../../linear_algebra/1_linear_systems/det.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | added sparse single and complex single factorization support |
| 2.0.0   | added triangle option 'upper' or 'lower' |

<!--
## 👤 Author

Allan CORNET
-->
