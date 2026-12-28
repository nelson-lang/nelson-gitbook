# gcbo

Graphics object whose callback is running.

## 📝 Syntax

- h = gcbo()
- [h, fig] = gcbo()

## 📤 Output argument

- h - a graphics object: the object whose callback is running, or [] when no callback is running.
- fig - a graphics object: the figure that contains h, or [] when no callback is running.

## 📄 Description


<b>h = gcbo()</b> returns the graphics object that owns the callback being executed, for example the push button whose <b>Callback</b> or <b>CreateFcn</b> is running. 

When callbacks are nested, the object of the innermost one is returned. 

Outside a callback, or when the object has been deleted in the meantime, <b>h</b> and <b>fig</b> are both empty ([]). 

<b>[h, fig] = gcbo()</b> also returns the figure that contains the object. When the object is a figure, <b>fig</b> is that figure. When the object is not inside a figure, <b>fig</b> is the current figure (a figure is created if none exists). 

It is useful when the same callback function is shared by several objects and must know which one triggered it.

## 💡 Examples

The callback reads the object that called it.

```matlab
f = figure('Visible', 'off');
b = uicontrol(f, 'Style', 'pushbutton', 'String', 'OK', ...
  'CreateFcn', 'disp(gcbo().Style)');
isempty(gcbo())
```
One callback shared by two buttons (click a button).

```matlab
f = figure();
cb = 'disp(gcbo().String)';
uicontrol(f, 'Style', 'pushbutton', 'String', 'Left', 'Position', [20 20 80 30], 'Callback', cb);
uicontrol(f, 'Style', 'pushbutton', 'String', 'Right', 'Position', [120 20 80 30], 'Callback', cb);
```


## 🔗 See also

[gcbf](../../../graphics/2_graphics_objects/1_object_management/gcbf.md), [gco](../../../graphics/2_graphics_objects/1_object_management/gco.md), [gcf](../../../graphics/2_graphics_objects/1_object_management/gcf.md), [uicontrol](../../../graphics/2_graphics_objects/3_ui_controls/uicontrol.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
