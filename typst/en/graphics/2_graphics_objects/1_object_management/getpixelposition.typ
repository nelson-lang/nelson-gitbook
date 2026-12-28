#import "../../nelson_help.typ": *

= getpixelposition <graphics:2_graphics_objects.1_object_management.getpixelposition>

Position of a graphics object in pixels.

== Syntax

- #raw("position = getpixelposition(h)");
- #raw("position = getpixelposition(h, recursive)");

== Input argument

/ h: a scalar graphics object, or the number of a figure.
/ recursive: a logical scalar: false (default) for a position relative to the parent, true for a position relative to the figure.

== Output argument

/ position: a 1x4 double vector \[left bottom width height\] in pixels.

== Description

#strong[position \= getpixelposition(h)]; returns the #strong[Position]; of #strong[h]; converted to pixels, whatever its #strong[Units];. The position is relative to the parent of #strong[h];, and the first pixel of the parent is 1. The object is not modified.

 #strong[position \= getpixelposition(h, true)]; returns the position relative to the figure that holds #strong[h];: for every container between #strong[h]; and the figure, its left and bottom values (counted from 1) and the thickness of its border and title are added.

 For a figure, the position is relative to the screen.

 An object that has no four element #strong[Position]; expressed in #strong[Units]; (a line, a text, the root) and an empty input return \[0 0 0 0\].

 The #strong['characters']; unit is a cell of 7 by 15 points (28\/3 by 20 pixels), whatever the font of the object.


== Example

``````matlab
f = figure('Visible', 'off', 'Position', [100 100 500 400]);
p = uipanel(f, 'Units', 'normalized', 'Position', [0.1 0.2 0.5 0.25]);
b = uicontrol(p, 'Units', 'pixels', 'Position', [10 12 60 20]);
getpixelposition(p)
getpixelposition(b)
getpixelposition(b, true)
close(f);
``````


== See also

#nlink(<graphics:2_graphics_objects.1_object_management.setpixelposition>)[setpixelposition];, #nlink(<graphics:2_graphics_objects.1_object_management.ancestor>)[ancestor];, #nlink(<graphics:2_graphics_objects.1_object_management.figure>)[figure];, #nlink(<graphics:2_graphics_objects.3_ui_controls.uipanel>)[uipanel];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
