# legendre

Associated Legendre functions.

## 📝 Syntax

- P = legendre(n, X)
- P = legendre(n, X, normalization)

## 📥 Input argument

- n - degree: a nonnegative integer scalar.
- X - a real single or double array with values in [-1, 1].
- normalization - <b>'unnorm'</b> (default), <b>'sch'</b> (Schmidt semi-normalized) or <b>'norm'</b> (fully normalized).

## 📤 Output argument

- P - values of orders <b>m = 0..n</b> along the first dimension.

## 📄 Description


<b>P = legendre(n, X)</b> evaluates the associated Legendre functions <b>P(n, m, x)</b> of degree <b>n</b> and orders <b>m = 0, 1, ..., n</b>, including the factor <b>(-1)^m</b>. Row <b>m + 1</b> of <b>P</b> holds order <b>m</b>. 

For a vector <b>X</b>, <b>P</b> is <b>(n + 1)</b>-by-<b>numel(X)</b>. For an array, <b>P</b> has size <b>[n + 1, size(X)]</b>. 

<b>'sch'</b> scales by <b>(-1)^m \* sqrt(2 \* (n - m)! / (n + m)!)</b> for <b>m > 0</b>, and <b>'norm'</b> by <b>(-1)^m \* sqrt((n + 1/2) \* (n - m)! / (n + m)!)</b>. 

The values are computed with a normalized recurrence that does not overflow for large <b>n</b>.

## 💡 Example



```matlab
legendre(2, [0 0.5 1])
legendre(3, 0.1, 'sch')
```


## 🔗 See also

[polyval](../polynomial_functions/polyval.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
