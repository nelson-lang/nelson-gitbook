# besselh

Bessel function of the third kind (Hankel function).

## 📝 Syntax

- H = besselh(nu, Z)
- H = besselh(nu, K, Z)
- H = besselh(nu, K, Z, scale)

## 📥 Input argument

- nu - order: real array.
- K - 1 (default) for the first kind, 2 for the second kind.
- Z - argument: real or complex array.
- scale - 0 (default) or 1 to return the scaled values.

## 📤 Output argument

- H - Hankel function.

## 📄 Description


<b>besselh(nu, K, Z)</b> computes the Hankel function of the first kind (K = 1), J + iY, or of the second kind (K = 2), J - iY, for each element of NU and Z. <b>besselh(nu, Z)</b> uses K = 1. 

<b>besselh(nu, K, Z, 1)</b> returns <b>besselh(nu, K, Z) .\* exp(-1i \* Z)</b> for K = 1 and <b>besselh(nu, K, Z) .\* exp(1i \* Z)</b> for K = 2. 

NU and Z must have the same size, or one of them can be a scalar. 

The result is single when an input is single, and real when every imaginary part is zero. 

Values are computed with a C++ port of the Amos algorithms, for any real order and any complex argument.

## 📚 Bibliography

D. E. Amos, Algorithm 644: A portable package for Bessel functions of a complex argument and nonnegative order, ACM Transactions on Mathematical Software, 12 (1986), pp. 265-273.

## 💡 Examples



```matlab
H = besselh(0, 1, [0.5, 2.5])
```


```matlab
H = besselh(1.5, 2, 3 + 1i, 1)
```


```matlab
f = figure();
x = linspace(0.5, 15, 400);
H = besselh(0, 1, x);
plot(x, real(H), x, imag(H), x, abs(H));
ylim([-1.5, 1.5]);
grid on;
legend('real', 'imag', 'abs');
xlabel('x');
```
<img src="besselh.svg" align="middle"/>


## 🔗 See also

[besselj](../special_functions/besselj.md), [bessely](../special_functions/bessely.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
