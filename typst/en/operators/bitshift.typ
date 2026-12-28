#import "nelson_help.typ": *

= bitshift <operators:bitshift>

Shift bits by a given number of places.

== Syntax

- #raw("r = bitshift(A, k)");
- #raw("r = bitshift(A, k, assumedtype)");

== Input argument

/ A: an integer array, or a double array with nonnegative whole values.
/ k: the number of places: positive shifts left, negative shifts right. A double or integer array of whole values.
/ assumedtype: an integer class name used to read a double #strong[A]; (default #strong['uint64'];).

== Output argument

/ r: #strong[A]; shifted by #strong[k]; bits, of the same class as #strong[A];.

== Description

#strong[r \= bitshift(A, k)]; shifts the bits of #strong[A]; to the left by #strong[k]; places when #strong[k]; is positive, and to the right when it is negative.

 Bits moved past the width of the integer class are lost. A right shift of a signed integer keeps its sign.

 When #strong[A]; is a double, the shift is done in #strong[assumedtype]; (#strong[uint64]; by default) and the result stays double.

 #strong[A]; and #strong[k]; must have the same size, or one of them must be a scalar. A single #strong[k]; is accepted only with an integer #strong[A];; single and logical #strong[A]; are not supported.


== Example

``````matlab
bitshift(uint8(1), 0:8)
bitshift(int8(-100), -1)
bitshift(255, 4, 'uint8')
``````


== See also

#nlink(<operators:bitand>)[bitand];, #nlink(<operators:bitcmp>)[bitcmp];, #nlink(<operators:bitget>)[bitget];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
