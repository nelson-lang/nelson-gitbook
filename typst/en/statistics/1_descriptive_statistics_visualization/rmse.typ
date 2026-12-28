#import "../nelson_help.typ": *

= rmse <statistics:1_descriptive_statistics_visualization.rmse>

Root mean square error.

== Syntax

- #raw("E = rmse(F, A)");
- #raw("E = rmse(F, A, dim)");
- #raw("E = rmse(F, A, 'all')");
- #raw("E = rmse(..., nanflag)");
- #raw("E = rmse(..., 'Weights', w)");

== Input argument

/ F: forecast values: a single or double array.
/ A: actual values: a single or double array compatible with #strong[F];.
/ dim: dimension to operate along, or #strong['all'];.
/ nanflag: #strong['includenan']; (default) or #strong['omitnan'];.
/ w: weights given with #strong['Weights'];: a vector along #strong[dim]; or an array of the size of the data.

== Output argument

/ E: the root mean square error along #strong[dim];, single when an input is single.

== Description

#strong[E \= rmse(F, A)]; returns #strong[sqrt(mean(abs(F - A).^2))]; along the first dimension whose size is not 1. #strong[F]; and #strong[A]; follow implicit expansion.

 With #strong['Weights', w];, the mean is weighted: #strong[sqrt(sum(w .\* abs(F - A).^2) \/ sum(w))];. #strong['omitnan']; ignores #strong[NaN]; errors and their weights.


== Example

``````matlab
rmse([1 2 3], [1 2 4])
rmse([1 2; 3 4], [2 2; 3 6], 2)
``````


== See also

#nlink(<statistics:1_descriptive_statistics_visualization.mape>)[mape];, #nlink(<statistics:1_descriptive_statistics_visualization.mean>)[mean];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
