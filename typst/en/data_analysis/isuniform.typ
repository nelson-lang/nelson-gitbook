#import "nelson_help.typ": *

= isuniform <data_analysis:isuniform>

Check whether a vector is evenly spaced.

== Syntax

- #raw("tf = isuniform(v)");
- #raw("[tf, step] = isuniform(v)");

== Input argument

/ v: a real numeric or logical vector.

== Output argument

/ tf: a logical scalar: #strong[true]; when the spacing is constant up to round-off.
/ step: the spacing, or #strong[NaN]; when #strong[v]; is not evenly spaced.

== Description

#strong[\[tf, step\] \= isuniform(v)]; returns #strong[true]; when consecutive elements of #strong[v]; differ by the same amount, within a tolerance of four times the floating-point spacing of the largest end value. A vector with fewer than two elements, or with #strong[Inf]; or #strong[NaN]; values, is not uniform.

 #strong[step]; keeps the class of a single precision #strong[v];, and is a double otherwise.


== Example

``````matlab
[tf, step] = isuniform(0:0.25:1)
isuniform([1 2 4])
``````


== See also

#nlink(<data_analysis:issorted>)[issorted];, #nlink(<elementary_functions:1_array_creation_shape.linspace>)[linspace];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
