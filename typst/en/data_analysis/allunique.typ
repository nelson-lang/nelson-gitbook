#import "nelson_help.typ": *

= allunique <data_analysis:allunique>

Check whether all values are distinct.

== Syntax

- #raw("tf = allunique(A)");
- #raw("tf = allunique(A, 'rows')");

== Input argument

/ A: an array, a cell array of character vectors or a string array.
/ 'rows': compares rows instead of elements.

== Output argument

/ tf: a logical scalar: #strong[true]; when no value (or row) appears twice.

== Description

#strong[tf \= allunique(A)]; returns #strong[true]; when every element of #strong[A]; is distinct. #strong[NaN]; values are all distinct, and an empty array gives #strong[true];.

 #strong[tf \= allunique(A, 'rows')]; compares the rows of #strong[A];.


== Example

``````matlab
allunique([1 2 3])
allunique([1 2 2])
``````


== See also

#nlink(<data_analysis:numunique>)[numunique];, #nlink(<data_analysis:unique>)[unique];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
