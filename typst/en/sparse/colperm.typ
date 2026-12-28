#import "nelson_help.typ": *

= colperm <sparse:colperm>

Column permutation sorted by nonzero count.

== Syntax

- #raw("p = colperm(S)");

== Input argument

/ S: a sparse or full matrix.

== Output argument

/ p: a row vector permutation.

== Description

#strong[p \= colperm(S)]; orders the columns of #strong[S]; by increasing number of nonzero values; columns with the same count keep their order. #strong[S(:, p)]; often has less fill-in in factorizations.


== Example

``````matlab
S = sparse([1 0 1; 1 1 1; 0 0 1; 1 0 0]);
p = colperm(S)
``````


== See also

#nlink(<sparse:symrcm>)[symrcm];, #nlink(<sparse:nnz>)[nnz];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
