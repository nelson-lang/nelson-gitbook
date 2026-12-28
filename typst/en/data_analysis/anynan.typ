#import "nelson_help.typ": *

= anynan <data_analysis:anynan>

Check whether an array contains NaN values.

== Syntax

- #raw("tf = anynan(A)");

== Input argument

/ A: a numeric, char or logical array.

== Output argument

/ tf: a logical scalar: #strong[true]; when #strong[A]; has at least one #strong[NaN];.

== Description

#strong[tf \= anynan(A)]; returns #strong[true]; when at least one element of #strong[A]; is #strong[NaN];, including complex values with a #strong[NaN]; part. Integer, char and logical arrays never hold #strong[NaN];.


== Example

``````matlab
anynan([1 NaN 3])
anynan(int8([1 2]))
``````


== See also

#nlink(<data_analysis:anymissing>)[anymissing];, #nlink(<elementary_functions:7_indexing_dimensions.isnan>)[isnan];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
