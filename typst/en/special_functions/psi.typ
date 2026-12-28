#import "nelson_help.typ": *

= psi <special_functions:psi>

Digamma and polygamma functions.

== Syntax

- #raw("Y = psi(X)");
- #raw("Y = psi(k, X)");

== Input argument

/ X: a real nonnegative single or double array.
/ k: order of the derivative: a nonnegative integer scalar.

== Output argument

/ Y: an array of the size and class of #strong[X];.

== Description

#strong[Y \= psi(X)]; evaluates the digamma function, the logarithmic derivative of the gamma function: #strong[psi(x) \= gamma'(x) \/ gamma(x)];. #strong[psi(0)]; is #strong[-Inf];.

 #strong[Y \= psi(k, X)]; evaluates the polygamma function of order #strong[k];, the #strong[k];-th derivative of #strong[psi];. #strong[psi(0, X)]; is #strong[psi(X)];.

 Values are computed with the asymptotic expansion after shifting small arguments with the recurrence #strong[psi(x + 1) \= psi(x) + 1\/x];.


== Example

``````matlab
psi(1)
psi(1, [1 2 3])
-psi(1) % Euler constant
``````


== See also

#nlink(<special_functions:gamma>)[gamma];, #nlink(<special_functions:gammaln>)[gammaln];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
