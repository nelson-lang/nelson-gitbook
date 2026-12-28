#import "../nelson_help.typ": *

= mape <statistics:1_descriptive_statistics_visualization.mape>

Mean absolute percentage error.

== Syntax

- #raw("E = mape(F, A)");
- #raw("E = mape(F, A, dim)");
- #raw("E = mape(F, A, 'all')");
- #raw("E = mape(..., nanflag)");
- #raw("E = mape(..., 'Weights', w)");

== Input argument

/ F: forecast values: a single or double array.
/ A: actual values: a single or double array compatible with #strong[F];.
/ dim: dimension to operate along, or #strong['all'];.
/ nanflag: #strong['includenan']; (default) or #strong['omitnan'];.
/ w: weights given with #strong['Weights'];: a vector along #strong[dim]; or an array of the size of the data.

== Output argument

/ E: the mean absolute percentage error along #strong[dim];, in percent.

== Description

#strong[E \= mape(F, A)]; returns #strong[100 \* mean(abs((A - F) .\/ A))]; along the first dimension whose size is not 1. A zero actual value with a nonzero error gives #strong[Inf];.

 The dimension, #strong['all'];, #strong[nanflag]; and #strong['Weights']; options work as for #strong[rmse];.


== Example

``````matlab
mape([1 2 4], [1 2 3])
``````


== See also

#nlink(<statistics:1_descriptive_statistics_visualization.rmse>)[rmse];, #nlink(<statistics:1_descriptive_statistics_visualization.mean>)[mean];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
