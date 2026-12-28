#import "../../nelson_help.typ": *

= getrangefromclass <image_processing:1_image_basics.1_image_types_color.getrangefromclass>

Default display range of an image class.

== Syntax

- #raw("range = getrangefromclass(I)");

== Input argument

/ I: a numeric or logical image.

== Output argument

/ range: a 1-by-2 double vector.

== Description

#strong[range \= getrangefromclass(I)]; returns #strong[\[0 1\]]; for double, single and logical images, and #strong[\[intmin intmax\]]; of the class for integer images.


== Example

``````matlab
getrangefromclass(uint8(1))
getrangefromclass(int16(1))
``````


== See also

#nlink(<integer:intmax>)[intmax];, #nlink(<integer:intmin>)[intmin];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
