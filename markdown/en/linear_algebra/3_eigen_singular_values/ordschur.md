# ordschur

Reorder the eigenvalues of a Schur decomposition.

## 📝 Syntax

- [US, TS] = ordschur(U, T, select)
- [US, TS] = ordschur(U, T, region)
- [US, TS] = ordschur(U, T, clusters)

## 📥 Input argument

- U, T - matrices returned by schur.
- select - logical vector: the selected eigenvalues come first.
- region - 'lhp', 'rhp' (left or right half-plane), 'udi' or 'udo' (inside or outside the unit disk).
- clusters - vector of cluster indices: clusters are sorted in descending order.

## 📤 Output argument

- US, TS - reordered decomposition: US\*TS\*US' = U\*T\*U'.

## 📄 Description


<b>ordschur</b> reorders a Schur decomposition so that the selected eigenvalues are at the top left of TS.

## 💡 Example



```matlab
A = [1 2; 3 -4];
[U, T] = schur(A);
[US, TS] = ordschur(U, T, 'rhp');
ordeig(TS)
norm(US * TS * US' - A)
```


## 🔗 See also

[schur](../../linear_algebra/3_eigen_singular_values/schur.md), [ordeig](../../linear_algebra/3_eigen_singular_values/ordeig.md), [ordqz](../../linear_algebra/3_eigen_singular_values/ordqz.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
