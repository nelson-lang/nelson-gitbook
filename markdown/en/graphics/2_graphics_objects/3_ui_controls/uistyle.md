# uistyle

Create a style for the cells of a table.

## 📝 Syntax

- s = uistyle()
- s = uistyle(propertyName, propertyValue, ...)

## 📥 Input argument

- propertyName, propertyValue - name-value pairs setting the style properties (names are case-insensitive), or a scalar structure with these fields.

## 📤 Output argument

- s - a uistyle object.

## 📄 Description


<b>s = uistyle(...)</b> creates a style that <b>addStyle</b> applies to cells, rows, columns or the whole of a <b>uitable</b>. An empty property leaves the value of the table in place. 

Properties: 

- <b>BackgroundColor</b>: cell color, as an RGB triplet, a hexadecimal code such as '#FF8800', a color name such as 'red' or 'r', or <b>[]</b>. It is stored as an RGB triplet of doubles. 
- <b>FontColor</b>: text color, with the same forms as <b>BackgroundColor</b>. 
- <b>FontWeight</b>: 'normal', 'bold' or ''. 
- <b>FontAngle</b>: 'normal', 'italic' or ''. 
- <b>FontName</b>: a font name or ''. 
- <b>HorizontalAlignment</b>: 'left', 'center', 'right' or ''. 
- <b>HorizontalClipping</b> ('left', 'right' or ''), <b>Icon</b>, <b>IconAlignment</b> ('left', 'center', 'right', 'leftmargin', 'rightmargin' or '') and <b>Interpreter</b> ('none', 'html', 'latex', 'tex' or ''): checked and stored, not drawn yet. 

Text values are stored as lower case character vectors. A uistyle is a value: changing it after <b>addStyle</b> does not change the table. 

Displaying a style lists the properties that are set, or every property when none is set.

## 💡 Example

Days under 4 hours of use in orange.

```matlab
f = figure('Position', [100 100 360 180]);
hours = [6.5; 3.2; 7.1; 2.8; 5.0];
t = uitable(f, 'Data', [(1:5)', hours], 'ColumnName', {'Day', 'Hours'}, 'Position', [10 10 340 160]);
s = uistyle('BackgroundColor', [1 0.65 0], 'FontWeight', 'bold')
addStyle(t, s, 'row', find(hours < 4));
```


## 🔗 See also

[addStyle](../../../graphics/2_graphics_objects/3_ui_controls/addStyle.md), [removeStyle](../../../graphics/2_graphics_objects/3_ui_controls/removeStyle.md), [uitable](../../../graphics/2_graphics_objects/3_ui_controls/uitable.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
