#import "../nelson_help.typ": *

= diff <linear_algebra:1_linear_systems.diff>

Differences and approximate derivatives.

== Syntax

- #raw("Y = diff(X)");
- #raw("Y = diff(X, n)");
- #raw("Y = diff(X, n, dim)");

== Input argument

/ X: vector or matrix (real or single)
/ n: difference order: positive integer scalar or \[\]
/ dim: dimension: positive integer scalar

== Output argument

/ Y: difference array: vector or matrix.

== Description

If #strong[X]; is a vector of length #strong[n];, result of #strong[diff(X)]; is a vector of first differences#strong[X(2) - X(1), ..., X(n) - X(n-1)];.

 If #strong[X]; is a matrix, result of #strong[diff(X)]; is a matrix of column differences along the first non-singleton dimension.

 #strong[diff(X, n)]; applies #strong[diff]; #strong[n]; times along that dimension. When #strong[n]; is not lower than its length, the result is empty along it (other dimensions are kept). #strong[diff(X, n, dim)]; works along #strong[dim];, which can be after the last dimension of #strong[X]; (its length is then 1).

 For a datetime array, #strong[diff]; returns the elapsed time between consecutive elements as a duration array (a daylight saving time change is taken into account). For a duration array, the result keeps the display format of #strong[X];.


== Examples

``````matlab
h = .01; x = 0:h:pi;
X = sin(x.^2);
R = diff(X)
``````

Elapsed time between datetime values.

``````matlab
t = datetime(2024, 10, 27, 0, 30, 0, 'TimeZone', 'Europe/Paris') + hours([0 1 2 4]);
d = diff(t)
``````


== See also

#nlink(<data_analysis:sum>)[sum];, #nlink(<data_analysis:prod>)[prod];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [datetime and duration inputs; an order not lower than the length gives an empty result along the dimension; any dimension after the last one.],
)

// Author: Allan CORNET
