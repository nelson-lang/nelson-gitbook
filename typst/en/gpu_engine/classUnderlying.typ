#import "nelson_help.typ": *

= classUnderlying <gpu_engine:classUnderlying>

Class of the data held by a gpuArray.

== Syntax

- #raw("c = classUnderlying(G)");

== Input argument

/ G: a gpuArray.

== Output argument

/ c: a character vector.

== Description

#strong[c \= classUnderlying(G)]; returns the class of the values stored on the device, the same as #strong[underlyingType(G)];.


== Example

``````matlab
classUnderlying(gpuArray(single(1)))
``````


== See also

#nlink(<gpu_engine:isaUnderlying>)[isaUnderlying];, #nlink(<types:underlyingType>)[underlyingType];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
