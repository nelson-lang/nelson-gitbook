# colperm

Column permutation sorted by nonzero count.

## 📝 Syntax

- p = colperm(S)

## 📥 Input argument

- S - a sparse or full matrix.

## 📤 Output argument

- p - a row vector permutation.

## 📄 Description


<b>p = colperm(S)</b> orders the columns of <b>S</b> by increasing number of nonzero values; columns with the same count keep their order. <b>S(:, p)</b> often has less fill-in in factorizations.

## 💡 Example



```matlab
S = sparse([1 0 1; 1 1 1; 0 0 1; 1 0 0]);
p = colperm(S)
```


## 🔗 See also

[symrcm](../sparse/symrcm.md), [nnz](../sparse/nnz.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
