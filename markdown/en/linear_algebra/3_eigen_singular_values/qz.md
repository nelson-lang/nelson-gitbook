# qz

Generalized Schur decomposition.

## 📝 Syntax

- AA = qz(A, B)
- [AA, BB, Q, Z] = qz(A, B)
- [AA, BB, Q, Z, V, W] = qz(A, B)
- [...] = qz(A, B, 'real')
- [...] = qz(A, B, 'complex')

## 📥 Input argument

- A, B - full square matrices of the same size, double or single.
- 'real' or 'complex' - form of the result.

## 📤 Output argument

- AA, BB - upper triangular matrices; AA has 2-by-2 blocks for complex eigenvalues in the real form.
- Q, Z - unitary matrices such that Q\*A\*Z = AA and Q\*B\*Z = BB.
- V, W - right and left generalized eigenvectors.

## 📄 Description


<b>qz</b> computes the generalized Schur decomposition of two matrices. 

Without option, the result is complex, except when A and B are real and all the eigenvalues are real. 

Use <b>ordeig</b> to get the eigenvalues and <b>ordqz</b> to change their order.

## 💡 Example



```matlab
A = [1 2; 3 4];
B = [2 0; 1 3];
[AA, BB, Q, Z] = qz(A, B)
norm(Q * A * Z - AA)
```


## 🔗 See also

[ordqz](../../linear_algebra/3_eigen_singular_values/ordqz.md), [ordeig](../../linear_algebra/3_eigen_singular_values/ordeig.md), [schur](../../linear_algebra/3_eigen_singular_values/schur.md), [eig](../../linear_algebra/3_eigen_singular_values/eig.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
