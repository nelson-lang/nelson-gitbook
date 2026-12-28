#import "nelson_help.typ": *

= paddata <data_analysis:paddata>

Pad data to a given length.

== Syntax

- #raw("B = paddata(A, m)");
- #raw("B = paddata(A, m, Name, Value)");

== Input argument

/ A: an array: numeric, logical, char, string or cell.
/ m: target length: a scalar, or a vector with one length per dimension.
/ Pattern: #strong['constant']; (default), #strong['edge'];, #strong['circular'];, #strong['flip']; or #strong['reflect'];.
/ FillValue: value used by the #strong['constant']; pattern. Default: 0, #strong[false];, #strong[char(0)];, a missing string or an empty cell.
/ Side: #strong['trailing']; (default), #strong['leading']; or #strong['both'];.
/ Dimension: #strong['auto']; (default) or the dimensions to operate along.

== Output argument

/ B: the padded array.

== Description

#strong[B \= paddata(A, m)]; appends values so that #strong[A]; has length #strong[m]; along its first non-singleton dimension. Data already longer than #strong[m]; is unchanged.

 #strong['edge']; repeats the end values, #strong['circular']; repeats the data periodically, #strong['flip']; mirrors it including the end values and #strong['reflect']; mirrors it without repeating them.

 With #strong['Side', 'both'];, #strong[floor(r\/2)]; values are added at the start and the rest at the end, #strong[r]; being the number to add.


== Example

``````matlab
paddata(1:3, 5)
paddata(1:3, 8, 'Pattern', 'reflect')
paddata([1 2; 3 4], [3 4], 'FillValue', NaN)
``````


== See also

#nlink(<data_analysis:trimdata>)[trimdata];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
