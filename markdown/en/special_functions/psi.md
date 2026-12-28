# psi

Digamma and polygamma functions.

## 📝 Syntax

- Y = psi(X)
- Y = psi(k, X)

## 📥 Input argument

- X - a real nonnegative single or double array.
- k - order of the derivative: a nonnegative integer scalar.

## 📤 Output argument

- Y - an array of the size and class of <b>X</b>.

## 📄 Description


<b>Y = psi(X)</b> evaluates the digamma function, the logarithmic derivative of the gamma function: <b>psi(x) = gamma'(x) / gamma(x)</b>. <b>psi(0)</b> is <b>-Inf</b>. 

<b>Y = psi(k, X)</b> evaluates the polygamma function of order <b>k</b>, the <b>k</b>-th derivative of <b>psi</b>. <b>psi(0, X)</b> is <b>psi(X)</b>. 

Values are computed with the asymptotic expansion after shifting small arguments with the recurrence <b>psi(x + 1) = psi(x) + 1/x</b>.

## 💡 Example



```matlab
psi(1)
psi(1, [1 2 3])
-psi(1) % Euler constant
```


## 🔗 See also

[gamma](../special_functions/gamma.md), [gammaln](../special_functions/gammaln.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
