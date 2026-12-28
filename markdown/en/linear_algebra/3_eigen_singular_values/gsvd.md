# gsvd

Generalized singular value decomposition.

## 📝 Syntax

- sigma = gsvd(A, B)
- [U, V, X, C, S] = gsvd(A, B)
- [U, V, X, C, S] = gsvd(A, B, 'econ')

## 📥 Input argument

- A - an m-by-p single or double matrix.
- B - an n-by-p single or double matrix.
- 0 or 'econ' - economy-size <b>U</b>, <b>V</b>, <b>C</b> and <b>S</b>.

## 📤 Output argument

- sigma - generalized singular values <b>sqrt(diag(C'\*C) ./ diag(S'\*S))</b> in increasing order.
- U, V - unitary matrices.
- X - a p-by-q matrix, q being the rank of <b>[A; B]</b>.
- C, S - nonnegative diagonal matrices with <b>C'\*C + S'\*S = eye(q)</b>.

## 📄 Description


<b>[U, V, X, C, S] = gsvd(A, B)</b> returns <b>A = U\*C\*X'</b> and <b>B = V\*S\*X'</b>. The diagonal of <b>C</b> increases and the diagonal of <b>S</b> decreases. 

When <b>m < q</b>, the nonzero values of <b>C</b> are on the diagonal that starts at column <b>q - m + 1</b>; the values of <b>S</b> are always on its main diagonal. 

<b>sigma = gsvd(A, B)</b> returns the generalized singular values; a zero value of <b>S</b> gives <b>Inf</b>. 

The decomposition comes from a column-pivoted QR factorization of <b>[A; B]</b>, which sets <b>q</b>, followed by a cosine-sine decomposition of its orthogonal factor.

## 💡 Example



```matlab
A = [1 2; 3 4; 5 6; 7 8];
B = [1 0; 1 1];
sigma = gsvd(A, B)
[U, V, X, C, S] = gsvd(A, B);
norm(U * C * X' - A)
```


## 🔗 See also

[svd](../../linear_algebra/3_eigen_singular_values/svd.md), [eig](../../linear_algebra/3_eigen_singular_values/eig.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
