#import "../../nelson_help.typ": *

= gobjects <graphics:2_graphics_objects.1_object_management.gobjects>

Create an array of graphics placeholders.

== Syntax

- #raw("h = gobjects()");
- #raw("h = gobjects(n)");
- #raw("h = gobjects(sz)");
- #raw("h = gobjects(sz1, ..., szN)");

== Input argument

/ n: a nonnegative integer: gives an n-by-n array.
/ sz: a row vector of nonnegative integers: the size of the array. An empty value gives a 0-by-0 array.
/ sz1, ..., szN: nonnegative integer scalars: the size of each dimension.

== Output argument

/ h: an array of class nelson.graphics.GraphicsPlaceholder.

== Description

#strong[h \= gobjects(...)]; returns an array filled with placeholder graphics objects. It is the graphics counterpart of #strong[zeros];: use it to preallocate an array that will later receive graphics objects, for example in a loop.

 #strong[gobjects()]; returns a 1-by-1 array. The sizes follow the same rules as #strong[zeros];.

 A placeholder is not a valid graphics object: #strong[isgraphics]; and #strong[ishandle]; return false for it. Once real graphics objects are stored in the array, its class changes to the common class of its elements.

 A size that is negative or not an integer, or a size argument that is not a row vector, raises the error #strong[Nelson:gobjects:invalidDimensions];.


== Example

``````matlab
f = figure('Visible', 'off');
h = gobjects(1, 3);
class(h)
isgraphics(h)
for k = 1:3
  h(k) = text(0.2, 0.25 * k, sprintf('line %d', k));
end
class(h)
isgraphics(h)
``````


== See also

#nlink(<graphics:2_graphics_objects.1_object_management.isgraphics>)[isgraphics];, #nlink(<types:ishandle>)[ishandle];, #nlink(<constructors_functions:zeros>)[zeros];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
