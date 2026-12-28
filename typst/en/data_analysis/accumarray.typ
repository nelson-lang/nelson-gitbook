#import "nelson_help.typ": *

= accumarray <data_analysis:accumarray>

Construct array by accumulation.

== Syntax

- #raw("A = accumarray(subs, val)");
- #raw("A = accumarray(subs, val, sz)");
- #raw("A = accumarray(subs, val, sz, fun)");
- #raw("A = accumarray(subs, val, sz, fun, fillval)");
- #raw("A = accumarray(subs, val, sz, fun, fillval, issparse)");

== Input argument

/ subs: subscripts: column vector, matrix of positive integers (one column per dimension) or cell array of index vectors.
/ val: values to accumulate: vector or scalar, numeric, logical or char.
/ sz: size of the output: row vector or \[\].
/ fun: accumulation function: function handle (default \@sum).
/ fillval: value for empty positions (default 0): a scalar of the output class, or a scalar cell for a cell output.
/ issparse: logical scalar: true returns a sparse array (double or single values, zero fill).

== Output argument

/ A: accumulated array.

== Description

#strong[accumarray(subs, val)]; groups the elements of #strong[val]; by the subscripts in #strong[subs]; and applies #strong[\@sum]; to each group.

 Each row of #strong[subs]; is the position in the output where the corresponding value of #strong[val]; is accumulated.

 #strong[fun]; replaces the default sum, and #strong[fillval]; sets the value of positions that receive no contribution.

 Output class: the default sum returns #strong[single]; for single values and #strong[double]; for every other class (integer sums do not saturate). With #strong[fun];, the output takes the class of the values returned by #strong[fun];, which receives each group with the class of #strong[val];; every call must return a scalar of the same class. A function returning a scalar cell gives a cell array.

 #strong[fillval]; must have the class of the output. When no group is formed, #strong[fun]; is never called and the output takes the class of #strong[fillval]; (double by default).


== Example

``````matlab
accumarray([1;2;1;3], [10;20;30;40])
accumarray([1;1;2], [3;5;7], [], @max)
class(accumarray([1;2;1], single([1;2;3])))
accumarray([1;2;1], int8([1;2;3]), [], @max)
``````


== See also

#nlink(<data_analysis:sum>)[sum];, #nlink(<data_analysis:unique>)[unique];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
