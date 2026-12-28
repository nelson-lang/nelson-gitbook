#import "nelson_help.typ": *

= numunique <data_analysis:numunique>

Number of distinct values.

== Syntax

- #raw("n = numunique(A)");
- #raw("n = numunique(A, 'rows')");

== Input argument

/ A: an array, a cell array of character vectors or a string array.
/ 'rows': counts distinct rows instead of distinct elements.

== Output argument

/ n: a double scalar: the number of distinct values (or rows).

== Description

#strong[n \= numunique(A)]; returns the number of distinct elements of #strong[A];. Every #strong[NaN]; value counts as distinct.

 #strong[n \= numunique(A, 'rows')]; returns the number of distinct rows of #strong[A];.


== Example

``````matlab
numunique([1 2 2 NaN NaN])
numunique([1 2; 1 2], 'rows')
``````


== See also

#nlink(<data_analysis:allunique>)[allunique];, #nlink(<data_analysis:unique>)[unique];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
