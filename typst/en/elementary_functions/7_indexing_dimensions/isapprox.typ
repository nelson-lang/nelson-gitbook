#import "../nelson_help.typ": *

= isapprox <elementary_functions:7_indexing_dimensions.isapprox>

Determine approximate equality, element by element.

== Syntax

- #raw("TF = isapprox(A, B)");
- #raw("TF = isapprox(A, B, tol)");
- #raw("TF = isapprox(A, B, 'AbsoluteTolerance', absTol)");
- #raw("TF = isapprox(A, B, 'RelativeTolerance', relTol)");
- #raw("TF = isapprox(A, B, 'AbsoluteTolerance', absTol, 'RelativeTolerance', relTol)");

== Input argument

/ A, B: numeric arrays (double, single, integer, real or complex, full or sparse) with compatible sizes.
/ tol: tolerance level: 'verytight' (default), 'tight', 'loose' or 'veryloose'.
/ absTol: absolute tolerance: nonnegative finite real double or single scalar or array.
/ relTol: relative tolerance: nonnegative finite real double or single scalar or array, smaller than 1.

== Output argument

/ TF: logical array: true where the elements of A and B are approximately equal.

== Description

#strong[TF \= isapprox(A, B)]; compares A and B element by element and returns a logical array with the size given by implicit expansion of A and B.

 Two finite values a and b are approximately equal when abs(a - b) \<\= max(absTol, relTol \* max(abs(a), abs(b))). For complex values, abs is the modulus.

 NaN is never approximately equal to anything. Inf and -Inf are only equal to themselves. A complex value with an infinite part must be exactly equal.

 A tolerance level sets both tolerances to the same value. When A or B is single, the single precision values are used, otherwise the double precision values:

 

- 'verytight': 1e-15 (double), 5e-7 (single).
- 'tight': 1e-12 (double), 1e-6 (single).
- 'loose': 1e-8 (double), 1e-4 (single).
- 'veryloose': 1e-3 (double), 1e-2 (single). When tolerances are given by name, a tolerance that is not given is 0. A tolerance level cannot be combined with named tolerances. Names and levels are case insensitive and can be shortened.

 Tolerance arrays expand like A and B. The result is sparse only when A and B are both sparse.

 Values are compared in double precision. int64 and uint64 values larger than flintmax in magnitude raise an error.

 To check that two whole arrays are approximately equal, use all(isapprox(A, B), 'all'), or isapproxnorm for a comparison based on a norm.


== Examples

Element-wise comparison

``````matlab
TF = isapprox([1 2 NaN Inf], [1 2 + 1e-16 NaN Inf])
TF = isapprox(1, [1 2; 1 1 + 1e-9])
``````

Tolerance levels

``````matlab
isapprox(pi, pi + 1e-10)
isapprox(pi, pi + 1e-10, 'loose')
isapprox(pi, single(pi))
``````

Named tolerances

``````matlab
isapprox(1, 1.5, 'AbsoluteTolerance', 0.6)
isapprox(100, 101, 'RelativeTolerance', 0.02)
all(isapprox(magic(3), magic(3) + 1e-6, 'AbsoluteTolerance', 1e-5), 'all')
``````


== See also

#nlink(<elementary_functions:7_indexing_dimensions.isequaln>)[isequaln];, #nlink(<elementary_functions:7_indexing_dimensions.isequal>)[isequal];, #nlink(<elementary_functions:7_indexing_dimensions.isapproxnorm>)[isapproxnorm];, #nlink(<assert_functions:assert_isapprox>)[assert\_isapprox];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [element-wise result with implicit expansion, tolerance levels, AbsoluteTolerance and RelativeTolerance; the numeric precision argument is removed.],
)

// Author: Allan CORNET
