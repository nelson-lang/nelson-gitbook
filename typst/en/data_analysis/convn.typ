#import "nelson_help.typ": *

= convn <data_analysis:convn>

N-D convolution.

== Syntax

- #raw("C = convn(A, B)");
- #raw("C = convn(A, B, shape)");

== Input argument

/ A: a numeric, char or logical N-D array.
/ B: a numeric, char or logical N-D array.
/ shape: #strong['full']; (default), #strong['same']; or #strong['valid'];.

== Output argument

/ C: the convolution: double, or single when an input is single.

== Description

#strong[C \= convn(A, B)]; returns the N-D convolution of #strong[A]; and #strong[B];, of size #strong[size(A) + size(B) - 1];.

 #strong['same']; keeps the central part of the size of #strong[A];. #strong['valid']; keeps only the values computed without zero padding, of size #strong[max(size(A) - size(B) + 1, 0)];.

 Integer, char and logical inputs are computed in double. Two inputs with at most two dimensions use #strong[conv2];.


== Example

``````matlab
A = reshape(1:8, 2, 2, 2);
C = convn(A, ones(2, 2, 2))
S = convn(A, ones(2, 1, 2), 'same')
``````


== See also

#nlink(<data_analysis:conv2>)[conv2];, #nlink(<data_analysis:conv>)[conv];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
