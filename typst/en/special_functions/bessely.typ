#import "nelson_help.typ": *

= bessely <special_functions:bessely>

Bessel function of the second kind.

== Syntax

- #raw("Y = bessely(nu, Z)");
- #raw("Y = bessely(nu, Z, scale)");

== Input argument

/ nu: order: real array.
/ Z: argument: real or complex array.
/ scale: 0 (default) or 1 to return the scaled values.

== Output argument

/ Y: Bessel function of the second kind.

== Description

#strong[bessely(nu, Z)]; computes the Bessel function of the second kind Y for each element of NU and Z. Y is infinite at Z \= 0 and complex on the negative real axis.

 Bessel functions are solutions of the Bessel differential equation:

 #latex("z^2 \\frac{d^2 w}{dz^2} + z \\frac{dw}{dz} + (z^2 - \\nu^2) w = 0"); #strong[bessely(nu, Z, 1)]; returns #strong[bessely(nu, Z) .\* exp(-abs(imag(Z)))];.

 NU and Z must have the same size, or one of them can be a scalar.

 The result is single when an input is single, and real when every imaginary part is zero.

 Values are computed with a C++ port of the Amos algorithms, for any real order and any complex argument.


== Bibliography

D. E. Amos, Algorithm 644: A portable package for Bessel functions of a complex argument and nonnegative order, ACM Transactions on Mathematical Software, 12 (1986), pp. 265-273.

== Examples

``````matlab
Y = bessely(0:3, 2.5)
``````

``````matlab
Y = bessely(1, -2)
``````

``````matlab
f = figure();
x = linspace(0.1, 20, 400);
[N, X] = meshgrid(0:2, x);
Y = bessely(N, X);
plot(x, Y);
ylim([-2, 1]);
grid on;
legend('Y_0', 'Y_1', 'Y_2');
xlabel('x');
``````


#align(center)[#image("bessely.svg")]

== See also

#nlink(<special_functions:besselj>)[besselj];, #nlink(<special_functions:besselh>)[besselh];, #nlink(<special_functions:besselk>)[besselk];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
