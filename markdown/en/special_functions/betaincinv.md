# betaincinv

Inverse of the regularized incomplete beta function.

## 📝 Syntax

- X = betaincinv(Y, Z, W)
- X = betaincinv(Y, Z, W, type)

## 📥 Input argument

- Y - probabilities in [0, 1]: a real single or double array.
- Z - a real nonnegative array, or a scalar.
- W - a real nonnegative array, or a scalar.
- type - <b>'lower'</b> (default) or <b>'upper'</b>.

## 📤 Output argument

- X - values in [0, 1] such that <b>betainc(X, Z, W, type) = Y</b>.

## 📄 Description


<b>X = betaincinv(Y, Z, W)</b> returns <b>X</b> such that <b>betainc(X, Z, W) = Y</b>. With <b>'upper'</b>, <b>X</b> solves <b>betainc(X, Z, W, 'upper') = Y</b>. 

The inputs must have the same size, or be scalars. <b>betaincinv(0, Z, W)</b> is <b>0</b> and <b>betaincinv(1, Z, W)</b> is <b>1</b>. 

Newton iterations on the logit <b>log(X / (1 - X))</b> start from the best of three approximations and stay inside a bracket narrowed by bisection.

## 💡 Example



```matlab
x = betaincinv([0.1 0.5 0.9], 2, 3)
betainc(x, 2, 3)
```


## 🔗 See also

[betainc](../special_functions/betainc.md), [gammaincinv](../special_functions/gammaincinv.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
