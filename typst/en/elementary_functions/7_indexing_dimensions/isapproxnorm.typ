#import "../nelson_help.typ": *

= isapproxnorm <elementary_functions:7_indexing_dimensions.isapproxnorm>

Determine approximate equality of whole arrays with a norm.

== Syntax

- #raw("TF = isapproxnorm(A, B)");
- #raw("TF = isapproxnorm(A, B, precision)");

== Input argument

/ A, B: numeric arrays (double, single, integer, real or complex, full or sparse).
/ precision: relative precision: nonnegative finite real numeric scalar, 0 by default.

== Output argument

/ TF: logical scalar: true when A and B are approximately equal as whole arrays.

== Description

#strong[TF \= isapproxnorm(A, B, precision)]; compares A and B as whole arrays and returns a single logical value.

 A and B are approximately equal when norm(A - B, 'fro') \<\= precision \* min(norm(A, 'fro'), norm(B, 'fro')).

 Real and imaginary parts are checked separately. NaN, Inf and -Inf values must be at the same places in A and B, and are then left out of the norms.

 A large element can absorb a small error on other elements, unlike the element-wise comparison of isapprox.

 A and B must have the same dimensions, otherwise the result is false. Two empty arrays are equal when their dimensions are equal.

 When A or B is sparse, both arrays must have the same pattern of nonzero values.

 Values are converted to double precision before the comparison, and very large values are scaled so that the norms do not overflow. With a precision of 0, A and B must be equal.

 assert\_isapprox uses isapproxnorm for its relative comparison.


== Examples

Whole-array comparison

``````matlab
isapproxnorm([1 1e5], [2 1e5], 1e-3)
isapprox([1 1e5], [2 1e5], 'RelativeTolerance', 1e-3)
``````

Special values

``````matlab
isapproxnorm([1 NaN Inf], [1 NaN Inf], eps)
isapproxnorm([NaN 1], [1 NaN], eps)
``````


== See also

#nlink(<elementary_functions:7_indexing_dimensions.isapprox>)[isapprox];, #nlink(<assert_functions:assert_isapprox>)[assert\_isapprox];, #nlink(<elementary_functions:2_elementary_math.norm>)[norm];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version, takes over the whole-array comparison of the previous isapprox.],
)

// Author: Allan CORNET
