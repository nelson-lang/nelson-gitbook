# pagelsqminnorm

Page-wise minimum norm least-squares solution.

## 📝 Syntax

- X = pagelsqminnorm(A, B)
- X = pagelsqminnorm(A, B, tol)
- X = pagelsqminnorm(..., rankWarn)

## 📥 Input argument

- A - a single or double N-D array.
- B - a single or double N-D array with as many rows as <b>A</b>.
- tol - rank tolerance, see <b>lsqminnorm</b>.
- rankWarn - <b>'nowarn'</b> (default) or <b>'warn'</b>.

## 📤 Output argument

- X - the array of solutions: <b>X(:,:,i) = lsqminnorm(A(:,:,i), B(:,:,i))</b>.

## 📄 Description


<b>X = pagelsqminnorm(A, B)</b> applies <b>lsqminnorm</b> to every page. Dimensions beyond the second must be equal or 1: a dimension of size 1 is repeated to match the other input.

## 💡 Example



```matlab
X = pagelsqminnorm(cat(3, [1 2; 2 4], [1 0; 0 2]), cat(3, [1; 2], [1; 1]))
```


## 🔗 See also

[lsqminnorm](../../linear_algebra/1_linear_systems/lsqminnorm.md), [pagemldivide](../../linear_algebra/4_matrix_functions/pagemldivide.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
