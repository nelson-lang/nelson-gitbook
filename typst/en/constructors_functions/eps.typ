#import "nelson_help.typ": *

= eps <constructors_functions:eps>

Creates an epsilon (machine precision)

== Syntax

- #raw("d = eps");
- #raw("d = eps(X)");
- #raw("d = eps('double')");
- #raw("d = eps('single')");
- #raw("d = eps('like', p)");

== Input argument

/ X: a double or single array (real or complex, full or sparse).
/ p: an array whose class, complexity and sparsity are given to the result.

== Output argument

/ d: a double or single: the spacing of floating-point numbers.

== Description

#strong[eps]; returns the machine precision 2^(-52) for double and 2^(-23) for single.

 eps(Inf), eps(-Inf) and eps(NaN) return NaN.

 #strong[eps(X)]; returns, element by element, the distance from #strong[abs(X)]; to the next larger number of the same class; the result is real and full, with the size of #strong[X];.

 #strong[eps('like', p)]; returns the value for the class of #strong[p];; a complex or sparse #strong[p]; gives a complex or sparse result.


== Examples

``````matlab
eps
``````

``````matlab
eps('double')
``````

``````matlab
eps('single')
``````


== See also

#nlink(<double:double>)[double];, #nlink(<single:single>)[single];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [eps(X) on arrays and the 'like' form added.],
)

// Author: Allan CORNET
