# besselj

Bessel function of the first kind.

## 📝 Syntax

- J = besselj(nu, Z)
- J = besselj(nu, Z, scale)

## 📥 Input argument

- nu - order: real array.
- Z - argument: real or complex array.
- scale - 0 (default) or 1 to return the scaled values.

## 📤 Output argument

- J - Bessel function of the first kind.

## 📄 Description


<b>besselj(nu, Z)</b> computes the Bessel function of the first kind J for each element of NU and Z. 

Bessel functions are solutions of the Bessel differential equation: 
$$z^2 \frac{d^2 w}{dz^2} + z \frac{dw}{dz} + (z^2 - \nu^2) w = 0$$
 

<b>besselj(nu, Z, 1)</b> returns <b>besselj(nu, Z) .\* exp(-abs(imag(Z)))</b>. 

NU and Z must have the same size, or one of them can be a scalar. 

The result is single when an input is single, and real when every imaginary part is zero. 

Values are computed with a C++ port of the Amos algorithms, for any real order and any complex argument.

## 📚 Bibliography

D. E. Amos, Algorithm 644: A portable package for Bessel functions of a complex argument and nonnegative order, ACM Transactions on Mathematical Software, 12 (1986), pp. 265-273.

## 💡 Examples



```matlab
J = besselj(0:3, 2.5)
```


```matlab
J = besselj(0.5, [1, -1, 2 + 3i])
```


```matlab
f = figure();
x = linspace(0, 20, 400);
[N, X] = meshgrid(0:3, x);
J = besselj(N, X);
plot(x, J);
grid on;
legend('J_0', 'J_1', 'J_2', 'J_3');
xlabel('x');
```
<img src="besselj.svg" align="middle"/>


## 🔗 See also

[bessely](../special_functions/bessely.md), [besselh](../special_functions/besselh.md), [besseli](../special_functions/besseli.md), [airy](../special_functions/airy.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
