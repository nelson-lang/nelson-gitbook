#import "../../nelson_help.typ": *

= removeStyle <graphics:2_graphics_objects.3_ui_controls.removeStyle>

Remove styles from a table.

== Syntax

- #raw("removeStyle(t)");
- #raw("removeStyle(t, orderNumbers)");

== Input argument

/ t: a uitable.
/ orderNumbers: a positive integer or a vector of positive integers: rows of #strong[StyleConfigurations];.

== Description

#strong[removeStyle(t)]; removes every style added with #strong[addStyle];.

 #strong[removeStyle(t, orderNumbers)]; removes the styles at these rows of #strong[t.StyleConfigurations];. The remaining styles keep their order and are numbered again from 1.

 An order number larger than the number of styles raises an error.


== Example

``````matlab
f = figure('Position', [100 100 420 180]);
t = uitable(f, 'Data', magic(4), 'Position', [10 10 400 160]);
addStyle(t, uistyle('BackgroundColor', 'y'), 'row', 2);
addStyle(t, uistyle('FontWeight', 'bold'), 'column', 1);
removeStyle(t, 1);
height(t.StyleConfigurations)
removeStyle(t);
height(t.StyleConfigurations)
``````


== See also

#nlink(<graphics:2_graphics_objects.3_ui_controls.addStyle>)[addStyle];, #nlink(<graphics:2_graphics_objects.3_ui_controls.uistyle>)[uistyle];, #nlink(<graphics:2_graphics_objects.3_ui_controls.uitable>)[uitable];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
