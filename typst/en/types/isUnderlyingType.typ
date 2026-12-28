#import "nelson_help.typ": *

= isUnderlyingType <types:isUnderlyingType>

Check the underlying data type.

== Syntax

- #raw("tf = isUnderlyingType(X, typename)");

== Input argument

/ X: any value.
/ typename: a class name, or a category: #strong['numeric'];, #strong['float']; or #strong['integer'];.

== Output argument

/ tf: a logical scalar.

== Description

#strong[tf \= isUnderlyingType(X, typename)]; returns #strong[true]; when #strong[underlyingType(X)]; is #strong[typename];, or belongs to the given category. For a gpuArray the type of the data on the device is used.


== Example

``````matlab
isUnderlyingType(single(1), 'float')
isUnderlyingType(int8(1), 'single')
``````


== See also

#nlink(<types:underlyingType>)[underlyingType];, #nlink(<types:isa>)[isa];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
