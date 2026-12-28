#import "nelson_help.typ": *

= realmin <double:realmin>

Smallest positive floating-point number.

== Syntax

- #raw("R = realmin()");
- #raw("R = realmin('double')");
- #raw("R = realmin('single')");
- #raw("R = realmin('like', p)");

== Input argument

/ p: an array whose class, complexity and sparsity are given to the result.

== Output argument

/ R: a double or single.

== Description

#strong[realmin]; returns smallest positive floating-point number.

 #strong[realmin('like', p)]; returns the value for the class of #strong[p];; a complex or sparse #strong[p]; gives a complex or sparse result.


== Example

``````matlab
realmin
realmin('double')
realmin('single')
``````


== See also

#nlink(<double:realmax>)[realmax];, #nlink(<integer:intmin>)[intmin];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.10.0], [initial version],
  [2.0.0], ['like' form added.],
)

// Author: Allan CORNET
