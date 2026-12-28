#import "nelson_help.typ": *

= airy <special_functions:airy>

Airy functions.

== Syntax

- #raw("W = airy(Z)");
- #raw("W = airy(K, Z)");
- #raw("W = airy(K, Z, scale)");

== Input argument

/ K: 0 (default) for Ai, 1 for the derivative of Ai, 2 for Bi, 3 for the derivative of Bi.
/ Z: argument: real or complex array.
/ scale: 0 (default) or 1 to return the scaled values.

== Output argument

/ W: Airy function or its derivative.

== Description

#strong[airy(K, Z)]; computes the Airy function Ai (K \= 0), its derivative (K \= 1), the Airy function Bi (K \= 2) or its derivative (K \= 3) for each element of Z. #strong[airy(Z)]; returns Ai(Z). Ai and Bi are solutions of the Airy equation:

 #latex("\\frac{d^2 w}{dz^2} - z w = 0"); With scale \= 1, Ai and its derivative are multiplied by #strong[exp(2\/3 \* Z.^(3\/2))];, Bi and its derivative by #strong[exp(-abs(real(2\/3 \* Z.^(3\/2))))];.

 The result is single when an input is single, and real when every imaginary part is zero.

 Values are computed with a C++ port of the Amos algorithms, for any real order and any complex argument.


== Bibliography

D. E. Amos, Algorithm 644: A portable package for Bessel functions of a complex argument and nonnegative order, ACM Transactions on Mathematical Software, 12 (1986), pp. 265-273.

== Examples

``````matlab
W = airy([-5, 0, 1.5])
``````

``````matlab
W = airy(2, [-5, 0, 5])
``````

``````matlab
f = figure();
x = linspace(-10, 2.5, 500);
plot(x, airy(0, x), x, airy(2, x));
ylim([-0.6, 1.5]);
grid on;
legend('Ai', 'Bi');
xlabel('x');
``````


#align(center)[#image("airy.svg")]

== See also

#nlink(<special_functions:besselk>)[besselk];, #nlink(<special_functions:besseli>)[besseli];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
