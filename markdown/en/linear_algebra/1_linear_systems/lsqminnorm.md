# lsqminnorm

Minimum norm least-squares solution of a linear system.

## 📝 Syntax

- X = lsqminnorm(A, B)
- X = lsqminnorm(A, B, tol)
- X = lsqminnorm(..., rankWarn)

## 📥 Input argument

- A - a single or double matrix (sparse input is converted to full).
- B - a single or double matrix with as many rows as <b>A</b>.
- tol - rank tolerance. Default: <b>max(size(A)) \* eps(norm(A, 'fro'))</b>.
- rankWarn - <b>'nowarn'</b> (default) or <b>'warn'</b> to report a rank deficiency.

## 📤 Output argument

- X - the solution with the smallest norm among the least-squares solutions.

## 📄 Description


<b>X = lsqminnorm(A, B)</b> returns the least-squares solution of <b>A \* X = B</b> that has the smallest norm, also when <b>A</b> is rank deficient or has more columns than rows. 

The rank is set by a QR factorization with column pivoting: diagonal values of the triangular factor not above <b>tol</b> are dropped. A complete orthogonal decomposition then gives the minimum norm solution. 

With <b>'warn'</b>, a warning reports the rank when it is lower than <b>min(size(A))</b>.

## 💡 Example



```matlab
A = [1 2; 2 4];
b = [1; 2];
x = lsqminnorm(A, b)
norm(x)
```


## 🔗 See also

[pagelsqminnorm](../../linear_algebra/4_matrix_functions/pagelsqminnorm.md), [pinv](../../elementary_functions/2_elementary_math/pinv.md), [lscov](../../linear_algebra/1_linear_systems/lscov.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
