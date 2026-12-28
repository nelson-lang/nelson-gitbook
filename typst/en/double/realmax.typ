#import "nelson_help.typ": *

= realmax <double:realmax>

Largest positive floating-point number.

== Syntax

- #raw("R = realmax()");
- #raw("R = realmax('double')");
- #raw("R = realmax('single')");
- #raw("R = realmax('like', p)");

== Input argument

/ p: an array whose class, complexity and sparsity are given to the result.

== Output argument

/ R: a double or single.

== Description

#strong[realmax]; returns largest positive floating-point number.

 #strong[realmax('like', p)]; returns the value for the class of #strong[p];; a complex or sparse #strong[p]; gives a complex or sparse result.


== Example

``````matlab
realmax
realmax('double')
realmax('single')
``````


== See also

#nlink(<integer:intmax>)[intmax];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], ['like' form added.],
)

// Author: Allan CORNET
