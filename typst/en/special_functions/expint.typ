#import "nelson_help.typ": *

= expint <special_functions:expint>

Exponential integral.

== Syntax

- #raw("Y = expint(X)");

== Input argument

/ X: a real or complex single or double array.

== Output argument

/ Y: an array of the size and class of #strong[X];.

== Description

#strong[Y \= expint(X)]; evaluates the exponential integral #strong[E1(x)];, the integral of #strong[exp(-t) \/ t]; from #strong[x]; to infinity, extended to complex values.

 For negative real values the result is complex with an imaginary part of #strong[-pi];. #strong[expint(0)]; is #strong[Inf];.

 A power series is used near the origin and on the left half plane, and a continued fraction elsewhere.


== Example

``````matlab
expint([0.5 1 2])
expint(-1)
expint(1 + 2i)
``````


== See also

#nlink(<special_functions:gammainc>)[gammainc];, #nlink(<elementary_functions:2_elementary_math.exp>)[exp];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
