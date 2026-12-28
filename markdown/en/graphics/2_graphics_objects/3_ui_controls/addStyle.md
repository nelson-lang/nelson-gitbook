# addStyle

Apply a style to cells, rows or columns of a table.

## 📝 Syntax

- addStyle(t, s)
- addStyle(t, s, 'cell', indices)
- addStyle(t, s, 'row', rows)
- addStyle(t, s, 'column', columns)
- addStyle(t, s, 'table', '')

## 📥 Input argument

- t - a uitable, in a figure or in a uifigure.
- s - a scalar uistyle object.
- indices - an N-by-2 matrix of positive integers: one [row, column] pair per cell.
- rows - a positive integer or a vector of positive integers.
- columns - a positive integer, a vector of positive integers, or variable names (a text, a string array or a cell array of texts) when <b>Data</b> is a table.

## 📄 Description


<b>addStyle(t, s)</b> applies the style <b>s</b> to the whole table, like <b>addStyle(t, s, 'table', '')</b>. 

<b>addStyle(t, s, target, index)</b> applies it to the cells, rows or columns given by <b>index</b>. The target name is case-insensitive. 

Each call adds a row to the read-only <b>StyleConfigurations</b> property of the table. Styles are applied in the order they were added: when two styles set the same property of a cell, the style added last wins, whatever its target. A property left empty in a style keeps the value given by earlier styles, or by the table (<b>BackgroundColor</b>, <b>ForegroundColor</b>, font properties). 

Indices are not checked against the size of <b>Data</b>: a style on a row or column that does not exist is kept and draws nothing. Changing <b>Data</b> keeps the styles. 

Use <b>removeStyle</b> to remove styles.

## 💡 Example

Styles on a cell, a row and a column.

```matlab
f = figure('Position', [100 100 420 180]);
t = uitable(f, 'Data', magic(4), 'Position', [10 10 400 160]);
addStyle(t, uistyle('BackgroundColor', [1 0.65 0]), 'cell', [2 3; 4 1]);
addStyle(t, uistyle('FontColor', 'b', 'FontWeight', 'bold'), 'row', 1);
addStyle(t, uistyle('HorizontalAlignment', 'center', 'FontAngle', 'italic'), 'column', 4);
t.StyleConfigurations
```


## 🔗 See also

[uistyle](../../../graphics/2_graphics_objects/3_ui_controls/uistyle.md), [removeStyle](../../../graphics/2_graphics_objects/3_ui_controls/removeStyle.md), [uitable](../../../graphics/2_graphics_objects/3_ui_controls/uitable.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
