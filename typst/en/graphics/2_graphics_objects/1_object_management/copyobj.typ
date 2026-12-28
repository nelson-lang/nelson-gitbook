#import "../../nelson_help.typ": *

= copyobj <graphics:2_graphics_objects.1_object_management.copyobj>

Copy graphics objects and their children.

== Syntax

- #raw("c = copyobj(h)");
- #raw("c = copyobj(h, parent)");

== Input argument

/ h: a graphics object or an array of graphics objects to copy.
/ parent: a scalar graphics object: the parent of the copies.

== Output argument

/ c: an array of graphics objects with the same size as h: the new objects.

== Description

#strong[c \= copyobj(h, parent)]; creates a new graphics object for each element of #strong[h];, gives it the property values of the original and attaches it to #strong[parent];. Children are copied too, so copying an axes also copies its lines, surfaces, texts and so on.

 #strong[c \= copyobj(h)]; attaches each copy to the parent of its original.

 The copies are independent: changing a property of a copy does not change the original.

 Mode properties such as #strong[XLimMode]; or #strong[XTickMode]; keep their 'auto' or 'manual' value on the copy, so an axes copied with automatic limits still adjusts them to the data it receives later.

 Copying a figure always creates a new top-level figure, whatever #strong[parent]; is; the new figure becomes the current figure.

 When several objects are copied into a parent that stacks its children (such as an axes), the copies are listed in #strong[c]; in the same order as in #strong[h];.

 The root object cannot be copied (error #strong[Nelson:copyobj:cannotCopyRoot];). An input that is not a graphics object raises an error.


== Example

Copy a line into the axes of another figure.

``````matlab
f1 = figure('Visible', 'off');
ax1 = axes(f1);
l = plot(ax1, 1:10, (1:10).^2, 'r');
f2 = figure('Visible', 'off');
ax2 = axes(f2);
c = copyobj(l, ax2);
isequal(c.Parent, ax2)
isequal(c.YData, l.YData)
c.Color = [0 0 1];
l.Color
``````


== See also

#nlink(<graphics:2_graphics_objects.1_object_management.findobj>)[findobj];, #nlink(<graphics:2_graphics_objects.1_object_management.allchild>)[allchild];, #nlink(<graphics:2_graphics_objects.1_object_management.gobjects>)[gobjects];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
