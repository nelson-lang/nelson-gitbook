# setpixelposition

Set the position of a graphics object in pixels.

## 📝 Syntax

- setpixelposition(h, position)
- setpixelposition(h, position, recursive)

## 📥 Input argument

- h - a scalar graphics object, or the number of a figure. Nothing is done for an empty value.
- position - a real four-element vector [left bottom width height] in pixels.
- recursive - a logical scalar: false (default) when the position is relative to the parent, true when it is relative to the figure.

## 📄 Description


<b>setpixelposition(h, position)</b> sets the <b>Position</b> of <b>h</b> from a position in pixels relative to its parent, the first pixel of the parent being 1. <b>Units</b> of <b>h</b> is kept: <b>Position</b> is stored converted to these units. 

<b>setpixelposition(h, position, true)</b> takes a position relative to the figure that holds <b>h</b>: the left and bottom values that <b>getpixelposition(parent, true)</b> reports for the parent container are subtracted first. 

For a figure, the position is relative to the screen. 

An error is raised for an object that has no four-element <b>Position</b>, such as a line or the root.

## 💡 Example



```matlab
f = figure('Visible', 'off', 'Position', [100 100 500 400]);
p = uipanel(f, 'Units', 'pixels', 'Position', [50 60 300 200]);
b = uicontrol(p, 'Units', 'normalized', 'Position', [0 0 0.5 0.5]);
setpixelposition(b, [21 31 100 40]);
b.Position
getpixelposition(b)
setpixelposition(b, [70 90 100 40], true);
getpixelposition(b)
close(f);
```


## 🔗 See also

[getpixelposition](../../../graphics/2_graphics_objects/1_object_management/getpixelposition.md), [figure](../../../graphics/2_graphics_objects/1_object_management/figure.md), [uipanel](../../../graphics/2_graphics_objects/3_ui_controls/uipanel.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
