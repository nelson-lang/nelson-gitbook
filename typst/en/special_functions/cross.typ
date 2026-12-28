#import "nelson_help.typ": *

= cross <special_functions:cross>

Cross product.

== Syntax

- #raw("R = cross(A, B)");
- #raw("R = cross(A, B, dim)");

== Input argument

/ A, B: numeric arrays.
/ dim: positive integer scalar: Dimension to operate along.

== Output argument

/ R: Vector cross Product.

== Description

#strong[R \= cross(A, B)]; returns the cross product of #strong[A]; and #strong[B];.

 When #strong[A]; and #strong[B]; are vectors, they must have 3 elements. The result is a column when both are columns, and a row otherwise.

 When #strong[A]; and #strong[B]; are arrays, they must have the same size. The product is taken along the first dimension of length 3, or along #strong[dim];, whose length must be 3.

 #strong[R]; has the class of the products of the elements: single when one input is single, the integer class for integer inputs (with saturation), double for logical or char inputs. Sparse inputs give a sparse result.


== Bibliography

https:\/\/en.wikipedia.org\/wiki\/Cross\_product

== Example

``````matlab
A = [1 2 3;4 5 6;7 8 9];
B = [9 8 7;6 5 4;3 2 1];
R = cross(A, B)
R = cross(A, B, 2)
``````


== See also

#nlink(<special_functions:dot>)[dot];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Author: Allan CORNET
