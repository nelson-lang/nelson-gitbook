# ordeig

Eigenvalues of a matrix in Schur form.

## 📝 Syntax

- E = ordeig(T)
- E = ordeig(AA, BB)

## 📥 Input argument

- T - matrix in Schur form.
- AA, BB - matrices in generalized Schur form.

## 📤 Output argument

- E - column vector of the eigenvalues, in their order along the diagonal.

## 📄 Description


<b>ordeig</b> returns the eigenvalues in the order of the diagonal blocks, as expected by <b>ordschur</b> and <b>ordqz</b>.

## 💡 Example



```matlab
T = schur([1 2; 3 4]);
ordeig(T)
```


## 🔗 See also

[schur](../../linear_algebra/3_eigen_singular_values/schur.md), [qz](../../linear_algebra/3_eigen_singular_values/qz.md), [ordschur](../../linear_algebra/3_eigen_singular_values/ordschur.md), [ordqz](../../linear_algebra/3_eigen_singular_values/ordqz.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
