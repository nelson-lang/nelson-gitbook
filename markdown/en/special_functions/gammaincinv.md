# gammaincinv

Inverse of the regularized incomplete gamma function.

## 📝 Syntax

- X = gammaincinv(Y, A)
- X = gammaincinv(Y, A, type)

## 📥 Input argument

- Y - probabilities in [0, 1]: a real single or double array.
- A - a real nonnegative array of the size of <b>Y</b>, or a scalar.
- type - <b>'lower'</b> (default) or <b>'upper'</b>.

## 📤 Output argument

- X - values such that <b>gammainc(X, A, type) = Y</b>.

## 📄 Description


<b>X = gammaincinv(Y, A)</b> returns <b>X</b> such that <b>gammainc(X, A) = Y</b>. With <b>'upper'</b>, <b>X</b> solves <b>gammainc(X, A, 'upper') = Y</b>, which keeps full accuracy for small upper tail probabilities. 

<b>Y</b> and <b>A</b> must have the same size, or one of them is a scalar. <b>gammaincinv(0, A)</b> is <b>0</b> and <b>gammaincinv(1, A)</b> is <b>Inf</b>. 

Newton iterations on <b>log(X)</b> start from the best of three approximations and stay inside a bracket narrowed by bisection.

## 💡 Example



```matlab
x = gammaincinv([0.1 0.5 0.9], 2)
gammainc(x, 2)
```


## 🔗 See also

[gammainc](../special_functions/gammainc.md), [betaincinv](../special_functions/betaincinv.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
