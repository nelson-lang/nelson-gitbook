#import "nelson_help.typ": *

= besselk <special_functions:besselk>

Modified Bessel function of the second kind.

== Syntax

- #raw("K = besselk(nu, Z)");
- #raw("K = besselk(nu, Z, scale)");

== Input argument

/ nu: order: real array.
/ Z: argument: real or complex array.
/ scale: 0 (default) or 1 to return the scaled values.

== Output argument

/ K: modified Bessel function of the second kind.

== Description

#strong[besselk(nu, Z)]; computes the modified Bessel function of the second kind K for each element of NU and Z. K is even in the order: besselk(-nu, Z) equals besselk(nu, Z).

 Modified Bessel functions are solutions of the modified Bessel equation:

 #latex("z^2 \\frac{d^2 w}{dz^2} + z \\frac{dw}{dz} - (z^2 + \\nu^2) w = 0"); #strong[besselk(nu, Z, 1)]; returns #strong[besselk(nu, Z) .\* exp(Z)];, which avoids underflow for large arguments.

 NU and Z must have the same size, or one of them can be a scalar.

 The result is single when an input is single, and real when every imaginary part is zero.

 Values are computed with a C++ port of the Amos algorithms, for any real order and any complex argument.


== Bibliography

D. E. Amos, Algorithm 644: A portable package for Bessel functions of a complex argument and nonnegative order, ACM Transactions on Mathematical Software, 12 (1986), pp. 265-273.

== Examples

``````matlab
K = besselk(0:3, 2.5)
``````

``````matlab
K = besselk(0.5, 1000, 1)
``````

``````matlab
f = figure();
x = linspace(0.05, 4, 400);
[N, X] = meshgrid(0:2, x);
K = besselk(N, X);
plot(x, K);
ylim([0, 5]);
grid on;
legend('K_0', 'K_1', 'K_2');
xlabel('x');
``````


#align(center)[#image("besselk.svg")]

== See also

#nlink(<special_functions:besseli>)[besseli];, #nlink(<special_functions:bessely>)[bessely];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
