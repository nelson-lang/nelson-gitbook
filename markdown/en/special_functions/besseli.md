# besseli

Modified Bessel function of the first kind.

## 📝 Syntax

- I = besseli(nu, Z)
- I = besseli(nu, Z, scale)

## 📥 Input argument

- nu - order: real array.
- Z - argument: real or complex array.
- scale - 0 (default) or 1 to return the scaled values.

## 📤 Output argument

- I - modified Bessel function of the first kind.

## 📄 Description


<b>besseli(nu, Z)</b> computes the modified Bessel function of the first kind I for each element of NU and Z. 

Modified Bessel functions are solutions of the modified Bessel equation: 
$$z^2 \frac{d^2 w}{dz^2} + z \frac{dw}{dz} - (z^2 + \nu^2) w = 0$$
 

<b>besseli(nu, Z, 1)</b> returns <b>besseli(nu, Z) .\* exp(-abs(real(Z)))</b>, which avoids overflow for large arguments. 

NU and Z must have the same size, or one of them can be a scalar. 

The result is single when an input is single, and real when every imaginary part is zero. 

Values are computed with a C++ port of the Amos algorithms, for any real order and any complex argument.

## 📚 Bibliography

D. E. Amos, Algorithm 644: A portable package for Bessel functions of a complex argument and nonnegative order, ACM Transactions on Mathematical Software, 12 (1986), pp. 265-273.

## 💡 Examples



```matlab
I = besseli(0:3, 2.5)
```


```matlab
I = besseli(1, 800, 1)
```


```matlab
f = figure();
x = linspace(0, 4, 400);
[N, X] = meshgrid(0:2, x);
I = besseli(N, X);
plot(x, I);
grid on;
legend('I_0', 'I_1', 'I_2');
xlabel('x');
```
<img src="besseli.svg" align="middle"/>


## 🔗 See also

[besselk](../special_functions/besselk.md), [besselj](../special_functions/besselj.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
