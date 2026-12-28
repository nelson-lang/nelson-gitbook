#import "../../nelson_help.typ": *

= uitable <graphics:2_graphics_objects.3_ui_controls.uitable>

Create table UI component (App Designer style).

== Syntax

- #raw("h = uitable()");
- #raw("h = uitable(parent)");
- #raw("h = uitable(..., propertyName, propertyValue)");

== Input argument

/ parent: parent object.
/ propertyName, propertyValue: name-value pairs.

== Output argument

/ h: UI object.

== Description

#strong[t \= uitable]; creates a table component. #strong[Data]; accepts numeric, logical, or cell arrays. Properties: #strong[ColumnName]; ('numbered' or cell), #strong[RowName];, #strong[ColumnWidth];, #strong[ColumnEditable];, #strong[ColumnSortable];, #strong[ColumnFormat];, #strong[RowStriping];, #strong[Selection];\/#strong[SelectionType];\/#strong[Multiselect];, #strong[DisplayData]; (read-only). Callbacks: #strong[CellEditCallback]; (event: Indices, EditData, NewData), #strong[SelectionChangedFcn];.

 Display properties:

 

- #strong[FontName];, #strong[FontSize]; (in #strong[FontUnits];, points by default), #strong[FontWeight];, #strong[FontAngle]; and #strong[ForegroundColor]; apply to the cells. The column header and the row header keep a fixed 12 pixel font. The height of a row follows the cell font.
- #strong[RowName];: 'numbered' (default) shows the row numbers, a cell array or a string array shows these names. An empty value (#strong[{}];, #strong['']; or #strong[\[\]];) hides the row header. Names are stored as a cell column and #strong[\[\]]; is stored as #strong[''];. #strong[ColumnName]; follows the same rules for the column header.
- #strong[BackgroundColor];: an n-by-3 array of RGB triplets, or color names. When #strong[RowStriping]; is 'on', row k uses color mod(k - 1, n) + 1. When it is 'off', every row uses the first color.
- #strong[ColumnWidth];: 'auto' (default), 'fit', a width with 'x' such as '2x', or a width in pixels, for all columns or per column in a cell array. 'fit' columns are as wide as their widest text. 'auto' and 'x' columns share the remaining width, 'auto' counting as '1x'. Columns not listed in the cell array are 'auto'.
- Numbers are aligned to the right of their cell, texts to the left.
- #strong[StyleConfigurations]; (read-only): the styles added with #strong[addStyle];, one row per style with the variables #strong[Target];, #strong[TargetIndex]; and #strong[Style];. A style colors or formats single cells, rows, columns or the whole table, in a figure or in a uifigure.
== Examples

Captured UI component for the help image.

``````matlab
f = uifigure('Visible', 'off', 'Name', 'Table', 'Position', [100 100 420 260]);
t = uitable(f, 'Data', magic(4), 'ColumnName', {'A', 'B', 'C', 'D'}, 'Position', [55 40 310 180]);
drawnow();
``````


#align(center)[#image("uitable_example.svg")]
uitable

``````matlab

f = uifigure();
t = uitable(f, 'Data', magic(4), 'ColumnName', {'A', 'B', 'C', 'D'}, 'ColumnEditable', true(1, 4));

``````

Named rows, larger cell font, striped rows and columns fitted to their text. RowName \= {} would hide the row header.

``````matlab

f = figure('Position', [100 100 520 220]);
data = {'Peak pressure', 32.5, 'cmH2O'; 'Tidal volume', 480, 'mL'; 'Rate', 18, '/min'};
t = uitable(f, 'Data', data, 'Position', [10 10 500 200], ...
  'ColumnName', {'Parameter', 'Value', 'Unit'}, 'RowName', {'P1', 'P2', 'P3'}, ...
  'FontSize', 12, 'BackgroundColor', [1 1 1; 0.93 0.96 1], 'ColumnWidth', {'fit', 'auto', 'auto'});

``````


== See also

#nlink(<gui:uifigure>)[uifigure];, #nlink(<graphics:2_graphics_objects.3_ui_controls.addStyle>)[addStyle];, #nlink(<graphics:2_graphics_objects.3_ui_controls.uistyle>)[uistyle];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
