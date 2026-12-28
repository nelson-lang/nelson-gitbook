#import "../../nelson_help.typ": *

= uistyle <graphics:2_graphics_objects.3_ui_controls.uistyle>

Create a style for the cells of a table.

== Syntax

- #raw("s = uistyle()");
- #raw("s = uistyle(propertyName, propertyValue, ...)");

== Input argument

/ propertyName, propertyValue: name-value pairs setting the style properties (names are case-insensitive), or a scalar structure with these fields.

== Output argument

/ s: a uistyle object.

== Description

#strong[s \= uistyle(...)]; creates a style that #strong[addStyle]; applies to cells, rows, columns or the whole of a #strong[uitable];. An empty property leaves the value of the table in place.

 Properties:

 

- #strong[BackgroundColor];: cell color, as an RGB triplet, a hexadecimal code such as '\#FF8800', a color name such as 'red' or 'r', or #strong[\[\]];. It is stored as an RGB triplet of doubles.
- #strong[FontColor];: text color, with the same forms as #strong[BackgroundColor];.
- #strong[FontWeight];: 'normal', 'bold' or ''.
- #strong[FontAngle];: 'normal', 'italic' or ''.
- #strong[FontName];: a font name or ''.
- #strong[HorizontalAlignment];: 'left', 'center', 'right' or ''.
- #strong[HorizontalClipping]; ('left', 'right' or ''), #strong[Icon];, #strong[IconAlignment]; ('left', 'center', 'right', 'leftmargin', 'rightmargin' or '') and #strong[Interpreter]; ('none', 'html', 'latex', 'tex' or ''): checked and stored, not drawn yet. Text values are stored as lower case character vectors. A uistyle is a value: changing it after #strong[addStyle]; does not change the table.

 Displaying a style lists the properties that are set, or every property when none is set.


== Example

Days under 4 hours of use in orange.

``````matlab
f = figure('Position', [100 100 360 180]);
hours = [6.5; 3.2; 7.1; 2.8; 5.0];
t = uitable(f, 'Data', [(1:5)', hours], 'ColumnName', {'Day', 'Hours'}, 'Position', [10 10 340 160]);
s = uistyle('BackgroundColor', [1 0.65 0], 'FontWeight', 'bold')
addStyle(t, s, 'row', find(hours < 4));
``````


== See also

#nlink(<graphics:2_graphics_objects.3_ui_controls.addStyle>)[addStyle];, #nlink(<graphics:2_graphics_objects.3_ui_controls.removeStyle>)[removeStyle];, #nlink(<graphics:2_graphics_objects.3_ui_controls.uitable>)[uitable];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
