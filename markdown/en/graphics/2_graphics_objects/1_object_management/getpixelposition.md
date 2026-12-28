# getpixelposition

Position of a graphics object in pixels.

## 📝 Syntax

- position = getpixelposition(h)
- position = getpixelposition(h, recursive)

## 📥 Input argument

- h - a scalar graphics object, or the number of a figure.
- recursive - a logical scalar: false (default) for a position relative to the parent, true for a position relative to the figure.

## 📤 Output argument

- position - a 1x4 double vector [left bottom width height] in pixels.

## 📄 Description


<b>position = getpixelposition(h)</b> returns the <b>Position</b> of <b>h</b> converted to pixels, whatever its <b>Units</b>. The position is relative to the parent of <b>h</b>, and the first pixel of the parent is 1. The object is not modified. 

<b>position = getpixelposition(h, true)</b> returns the position relative to the figure that holds <b>h</b>: for every container between <b>h</b> and the figure, its left and bottom values (counted from 1) and the thickness of its border and title are added. 

For a figure, the position is relative to the screen. 

An object that has no four element <b>Position</b> expressed in <b>Units</b> (a line, a text, the root) and an empty input return [0 0 0 0]. 

The <b>'characters'</b> unit is a cell of 7 by 15 points (28/3 by 20 pixels), whatever the font of the object.

## 💡 Example



```matlab
f = figure('Visible', 'off', 'Position', [100 100 500 400]);
p = uipanel(f, 'Units', 'normalized', 'Position', [0.1 0.2 0.5 0.25]);
b = uicontrol(p, 'Units', 'pixels', 'Position', [10 12 60 20]);
getpixelposition(p)
getpixelposition(b)
getpixelposition(b, true)
close(f);
```


## 🔗 See also

[setpixelposition](../../../graphics/2_graphics_objects/1_object_management/setpixelposition.md), [ancestor](../../../graphics/2_graphics_objects/1_object_management/ancestor.md), [figure](../../../graphics/2_graphics_objects/1_object_management/figure.md), [uipanel](../../../graphics/2_graphics_objects/3_ui_controls/uipanel.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
