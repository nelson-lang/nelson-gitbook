#import "nelson_help.typ": *

= trimdata <data_analysis:trimdata>

Trim data to a given length.

== Syntax

- #raw("B = trimdata(A, m)");
- #raw("B = trimdata(A, m, Name, Value)");

== Input argument

/ A: an array: numeric, logical, char, string or cell.
/ m: target length: a scalar, or a vector with one length per dimension.
/ Side: #strong['trailing']; (default), #strong['leading']; or #strong['both'];.
/ Dimension: #strong['auto']; (default) or the dimensions to operate along.

== Output argument

/ B: the trimmed array.

== Description

#strong[B \= trimdata(A, m)]; removes trailing elements so that #strong[A]; has length #strong[m]; along its first non-singleton dimension. Data already shorter than #strong[m]; is unchanged.

 When #strong[m]; is a vector, #strong[m(k)]; is the length along dimension #strong[k];.

 With #strong['Side', 'leading']; the first elements are removed. With #strong['both'];, #strong[floor(r\/2)]; elements are removed at the start and the rest at the end, #strong[r]; being the number to remove.


== Example

``````matlab
trimdata(1:6, 4)
trimdata(1:6, 3, 'Side', 'both')
trimdata(magic(4), [2 3])
``````


== See also

#nlink(<data_analysis:paddata>)[paddata];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
