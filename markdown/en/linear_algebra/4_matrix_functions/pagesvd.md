# pagesvd

Page-wise singular value decomposition.

## 📝 Syntax

- S = pagesvd(X)
- [U, S, V] = pagesvd(X)
- [U, S, V] = pagesvd(X, 'econ')
- [...] = pagesvd(..., outputForm)

## 📥 Input argument

- X - a single or double N-D array.
- 'econ' - economy-size decomposition (<b>0</b> is also accepted).
- outputForm - <b>'vector'</b> or <b>'matrix'</b>: shape of the singular values.

## 📤 Output argument

- S - singular values of each page, as a column (vector form) or a diagonal matrix.
- U - left singular vectors of each page.
- V - right singular vectors of each page.

## 📄 Description


<b>S = pagesvd(X)</b> returns the singular values of every page <b>X(:,:,i)</b> in decreasing order, as a column per page. 

<b>[U, S, V] = pagesvd(X)</b> returns the full decomposition <b>X(:,:,i) = U(:,:,i) \* S(:,:,i) \* V(:,:,i)'</b>, with <b>S</b> in matrix form by default. 

With <b>'econ'</b>, only the first <b>min(m, n)</b> singular vectors are kept. <b>outputForm</b> chooses the vector or the matrix form of <b>S</b> whatever the number of outputs.

## 💡 Example



```matlab
X = cat(3, [4 1; 2 3], [2 0; 1 5]);
S = pagesvd(X)
[U, S, V] = pagesvd(X, 'econ');
```


## 🔗 See also

[svd](../../linear_algebra/3_eigen_singular_values/svd.md), [pagemtimes](../../linear_algebra/4_matrix_functions/pagemtimes.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
