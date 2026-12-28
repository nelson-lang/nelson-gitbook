#import "nelson_help.typ": *

= isaUnderlying <gpu_engine:isaUnderlying>

Check the class of the data held by a gpuArray.

== Syntax

- #raw("tf = isaUnderlying(G, typename)");

== Input argument

/ G: a gpuArray.
/ typename: a class name, or #strong['numeric'];, #strong['float']; or #strong['integer'];.

== Output argument

/ tf: a logical scalar.

== Description

#strong[tf \= isaUnderlying(G, typename)]; returns #strong[true]; when the values stored on the device are of class #strong[typename]; or of the given category, like #strong[isUnderlyingType(G, typename)];.


== Example

``````matlab
isaUnderlying(gpuArray(single(1)), 'float')
``````


== See also

#nlink(<gpu_engine:classUnderlying>)[classUnderlying];, #nlink(<types:isUnderlyingType>)[isUnderlyingType];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
