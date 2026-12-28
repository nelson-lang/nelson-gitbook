# uitable

Create table UI component (App Designer style).

## 📝 Syntax

- h = uitable()
- h = uitable(parent)
- h = uitable(..., propertyName, propertyValue)

## 📥 Input argument

- parent - parent object.
- propertyName, propertyValue - name-value pairs.

## 📤 Output argument

- h - UI object.

## 📄 Description


<b>t = uitable</b> creates a table component. <b>Data</b> accepts numeric, logical, or cell arrays. Properties: <b>ColumnName</b> ('numbered' or cell), <b>RowName</b>, <b>ColumnWidth</b>, <b>ColumnEditable</b>, <b>ColumnSortable</b>, <b>ColumnFormat</b>, <b>RowStriping</b>, <b>Selection</b>/<b>SelectionType</b>/<b>Multiselect</b>, <b>DisplayData</b> (read-only). Callbacks: <b>CellEditCallback</b> (event: Indices, EditData, NewData), <b>SelectionChangedFcn</b>. 

Display properties: 

- <b>FontName</b>, <b>FontSize</b> (in <b>FontUnits</b>, points by default), <b>FontWeight</b>, <b>FontAngle</b> and <b>ForegroundColor</b> apply to the cells. The column header and the row header keep a fixed 12 pixel font. The height of a row follows the cell font. 
- <b>RowName</b>: 'numbered' (default) shows the row numbers, a cell array or a string array shows these names. An empty value (<b>{}</b>, <b>''</b> or <b>[]</b>) hides the row header. Names are stored as a cell column and <b>[]</b> is stored as <b>''</b>. <b>ColumnName</b> follows the same rules for the column header. 
- <b>BackgroundColor</b>: an n-by-3 array of RGB triplets, or color names. When <b>RowStriping</b> is 'on', row k uses color mod(k - 1, n) + 1. When it is 'off', every row uses the first color. 
- <b>ColumnWidth</b>: 'auto' (default), 'fit', a width with 'x' such as '2x', or a width in pixels, for all columns or per column in a cell array. 'fit' columns are as wide as their widest text. 'auto' and 'x' columns share the remaining width, 'auto' counting as '1x'. Columns not listed in the cell array are 'auto'. 
- Numbers are aligned to the right of their cell, texts to the left. 
- <b>StyleConfigurations</b> (read-only): the styles added with <b>addStyle</b>, one row per style with the variables <b>Target</b>, <b>TargetIndex</b> and <b>Style</b>. A style colors or formats single cells, rows, columns or the whole table, in a figure or in a uifigure.

## 💡 Examples

Captured UI component for the help image.

```matlab
f = uifigure('Visible', 'off', 'Name', 'Table', 'Position', [100 100 420 260]);
t = uitable(f, 'Data', magic(4), 'ColumnName', {'A', 'B', 'C', 'D'}, 'Position', [55 40 310 180]);
drawnow();
```
<img src="uitable_example.svg" align="middle"/>
uitable

```matlab

f = uifigure();
t = uitable(f, 'Data', magic(4), 'ColumnName', {'A', 'B', 'C', 'D'}, 'ColumnEditable', true(1, 4));

```
Named rows, larger cell font, striped rows and columns fitted to their text. RowName = {} would hide the row header.

```matlab

f = figure('Position', [100 100 520 220]);
data = {'Peak pressure', 32.5, 'cmH2O'; 'Tidal volume', 480, 'mL'; 'Rate', 18, '/min'};
t = uitable(f, 'Data', data, 'Position', [10 10 500 200], ...
  'ColumnName', {'Parameter', 'Value', 'Unit'}, 'RowName', {'P1', 'P2', 'P3'}, ...
  'FontSize', 12, 'BackgroundColor', [1 1 1; 0.93 0.96 1], 'ColumnWidth', {'fit', 'auto', 'auto'});

```


## 🔗 See also

[uifigure](../../../gui/uifigure.md), [addStyle](../../../graphics/2_graphics_objects/3_ui_controls/addStyle.md), [uistyle](../../../graphics/2_graphics_objects/3_ui_controls/uistyle.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
