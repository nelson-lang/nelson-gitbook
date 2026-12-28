# pagemrdivide

Page-wise right matrix division.

## 📝 Syntax

- X = pagemrdivide(B, A)
- [X, rcondA] = pagemrdivide(B, A)

## 📥 Input argument

- B - a single or double N-D array.
- A - a single or double N-D array with as many columns as <b>B</b>.

## 📤 Output argument

- X - the array of solutions: <b>X(:,:,i) = B(:,:,i) / A(:,:,i)</b>.
- rcondA - a 1-by-1-by-pages array of reciprocal condition estimates of the pages of <b>A</b>.

## 📄 Description


<b>X = pagemrdivide(B, A)</b> solves <b>X(:,:,i) \* A(:,:,i) = B(:,:,i)</b> for every page, like <b>mrdivide</b>. 

Dimensions beyond the second must be equal or 1: a dimension of size 1 is repeated to match the other input. No warning is shown for badly conditioned pages.

## 💡 Example



```matlab
A = cat(3, [4 1; 2 3], [2 0; 1 5]);
X = pagemrdivide([1 2], A)
```


## 🔗 See also

[pagemldivide](../../linear_algebra/4_matrix_functions/pagemldivide.md), [pagemtimes](../../linear_algebra/4_matrix_functions/pagemtimes.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
