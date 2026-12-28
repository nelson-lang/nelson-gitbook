#import "nelson_help.typ": *

= flintmax <double:flintmax>

Largest consecutive integer in floating-point format.

== Syntax

- #raw("R = flintmax()");
- #raw("R = flintmax('double')");
- #raw("R = flintmax('single')");
- #raw("R = flintmax('like', V)");

== Input argument

/ V: an array whose class, complexity and sparsity are given to the result.

== Output argument

/ R: a double or single.

== Description

#strong[flintmax]; returns largest consecutive integer in floating-point format.

 #strong[flintmax('like', V)]; returns the value for the class of #strong[V];; a complex or sparse #strong[V]; gives a complex or sparse result.


== Example

``````matlab
flintmax
flintmax('double')
flintmax('like', pi)
flintmax('single')
``````


== See also

#nlink(<integer:intmax>)[intmax];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], ['like' keeps the complexity and sparsity of the prototype.],
)

// Author: Allan CORNET
