# pagepinv

Page-wise pseudoinverse.

## 📝 Syntax

- Y = pagepinv(X)
- Y = pagepinv(X, tol)

## 📥 Input argument

- X - a single or double N-D array.
- tol - singular value tolerance used for every page.

## 📤 Output argument

- Y - the array of pseudoinverses: <b>Y(:,:,i) = pinv(X(:,:,i))</b>.

## 📄 Description


<b>Y = pagepinv(X)</b> returns the Moore-Penrose pseudoinverse of every page of <b>X</b>. An m-by-n page gives an n-by-m page. 

<b>Y = pagepinv(X, tol)</b> treats singular values below <b>tol</b> as zero. By default each page uses the tolerance of <b>pinv</b>.

## 💡 Example



```matlab
Y = pagepinv(cat(3, [1 2; 2 4], [1 0; 0 2]))
```


## 🔗 See also

[pinv](../../elementary_functions/2_elementary_math/pinv.md), [pageinv](../../linear_algebra/4_matrix_functions/pageinv.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
