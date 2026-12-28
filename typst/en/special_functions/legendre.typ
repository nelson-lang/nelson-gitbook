#import "nelson_help.typ": *

= legendre <special_functions:legendre>

Associated Legendre functions.

== Syntax

- #raw("P = legendre(n, X)");
- #raw("P = legendre(n, X, normalization)");

== Input argument

/ n: degree: a nonnegative integer scalar.
/ X: a real single or double array with values in \[-1, 1\].
/ normalization: #strong['unnorm']; (default), #strong['sch']; (Schmidt semi-normalized) or #strong['norm']; (fully normalized).

== Output argument

/ P: values of orders #strong[m \= 0..n]; along the first dimension.

== Description

#strong[P \= legendre(n, X)]; evaluates the associated Legendre functions #strong[P(n, m, x)]; of degree #strong[n]; and orders #strong[m \= 0, 1, ..., n];, including the factor #strong[(-1)^m];. Row #strong[m + 1]; of #strong[P]; holds order #strong[m];.

 For a vector #strong[X];, #strong[P]; is #strong[(n + 1)];-by-#strong[numel(X)];. For an array, #strong[P]; has size #strong[\[n + 1, size(X)\]];.

 #strong['sch']; scales by #strong[(-1)^m \* sqrt(2 \* (n - m)! \/ (n + m)!)]; for #strong[m \> 0];, and #strong['norm']; by #strong[(-1)^m \* sqrt((n + 1\/2) \* (n - m)! \/ (n + m)!)];.

 The values are computed with a normalized recurrence that does not overflow for large #strong[n];.


== Example

``````matlab
legendre(2, [0 0.5 1])
legendre(3, 0.1, 'sch')
``````


== See also

#nlink(<polynomial_functions:polyval>)[polyval];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
