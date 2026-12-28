# lscov

Least-squares solution with known covariance.

## 📝 Syntax

- x = lscov(A, b)
- x = lscov(A, b, w)
- x = lscov(A, b, V)
- x = lscov(A, b, V, alg)
- [x, stdx, mse, S] = lscov(...)

## 📥 Input argument

- A - an m-by-n single or double matrix.
- b - a single or double matrix with m rows.
- w - a vector of m nonnegative weights.
- V - an m-by-m symmetric positive semidefinite covariance matrix.
- alg - <b>'chol'</b> (default) or <b>'orth'</b>.

## 📤 Output argument

- x - the least-squares solution.
- stdx - estimated standard errors of <b>x</b>.
- mse - mean squared error of the weighted residuals.
- S - estimated covariance matrix of <b>x</b> (single column <b>b</b> only).

## 📄 Description


<b>x = lscov(A, b)</b> returns the ordinary least-squares solution of <b>A \* x = b</b>. 

<b>x = lscov(A, b, w)</b> minimizes <b>sum(w .\* (b - A\*x).^2)</b>. <b>x = lscov(A, b, V)</b> minimizes <b>(b - A\*x)' \* inv(V) \* (b - A\*x)</b>. When <b>V</b> is singular, the observations with zero variance are fitted exactly. 

<b>mse</b> is the sum of squared weighted residuals divided by the degrees of freedom <b>m - rank(A)</b>, or 0 when there are none. <b>stdx</b> and <b>S</b> are scaled by <b>mse</b>. 

When <b>A</b> is rank deficient, a warning is shown and dependent coefficients are set to zero. <b>alg</b> is accepted for compatibility: both values use the same factorization.

## 💡 Example



```matlab
A = [1 1; 1 2; 1 3];
b = [1; 2; 2];
[x, stdx, mse] = lscov(A, b)
xw = lscov(A, b, [1; 2; 1])
```


## 🔗 See also

[lsqminnorm](../../linear_algebra/1_linear_systems/lsqminnorm.md), [linsolve](../../linear_algebra/1_linear_systems/linsolve.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
