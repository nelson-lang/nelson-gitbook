# pagemldivide

Page-wise left matrix division.

## 📝 Syntax

- X = pagemldivide(A, B)
- [X, rcondA] = pagemldivide(A, B)

## 📥 Input argument

- A - a single or double N-D array: each page <b>A(:,:,i)</b> is a matrix.
- B - a single or double N-D array with as many rows as <b>A</b>.

## 📤 Output argument

- X - the array of solutions: <b>X(:,:,i) = A(:,:,i) \\ B(:,:,i)</b>.
- rcondA - a 1-by-1-by-pages array of reciprocal condition estimates of the pages of <b>A</b>.

## 📄 Description


<b>X = pagemldivide(A, B)</b> solves <b>A(:,:,i) \* X(:,:,i) = B(:,:,i)</b> for every page. Square pages are solved directly and rectangular pages in the least-squares sense, like <b>mldivide</b>. 

Dimensions beyond the second must be equal or 1: a dimension of size 1 is repeated to match the other input. 

No warning is shown for badly conditioned pages: request <b>rcondA</b> to check them. For a rectangular page it is the estimate for its triangular QR factor.

## 💡 Example



```matlab
A = cat(3, [4 1; 2 3], [2 0; 1 5]);
B = cat(3, [1; 2], [3; 4]);
X = pagemldivide(A, B)
```


## 🔗 See also

[pagemrdivide](../../linear_algebra/4_matrix_functions/pagemrdivide.md), [pagemtimes](../../linear_algebra/4_matrix_functions/pagemtimes.md), [pageinv](../../linear_algebra/4_matrix_functions/pageinv.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
