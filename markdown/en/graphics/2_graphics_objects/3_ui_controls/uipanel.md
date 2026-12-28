# uipanel

Create panel container.

## 📝 Syntax

- h = uipanel()
- h = uipanel(parent)
- h = uipanel(..., propertyName, propertyValue)

## 📥 Input argument

- parent - parent container (uifigure, figure, uipanel, uitab, uibuttongroup, uigridlayout).
- propertyName, propertyValue - name-value pairs.

## 📤 Output argument

- h - container object.

## 📄 Description


<b>p = uipanel</b> creates a panel container in a new figure (uifigure). A panel groups UI components; children are positioned relative to the panel. Main properties: <b>Title</b>, <b>TitlePosition</b> ('lefttop', 'centertop', 'righttop'), <b>BackgroundColor</b>, <b>ForegroundColor</b>, <b>BorderType</b> ('line', 'none'), <b>BorderWidth</b>, <b>BorderColor</b>, <b>Position</b>, <b>Scrollable</b>, <b>AutoResizeChildren</b>, <b>SizeChangedFcn</b>. 

In a figure, a new panel fills its parent: <b>Units</b> is 'normalized' and <b>Position</b> is [0 0 1 1]. In a uifigure, <b>Units</b> is 'pixels' and <b>Position</b> is [20 20 260 221]. 

<b>SizeChangedFcn</b> runs when the panel size changes, before the statement that resized it returns; in a uifigure it also runs when the panel moves. It runs once at creation when given to <b>uipanel</b> and never while <b>AutoResizeChildren</b> is 'on', the default in a uifigure ('off' in a figure). Nothing runs while the figure, the panel or a container holding the panel is invisible: the callback runs once when the figure is shown, and once when the panel, or the container that was hiding it, is shown if the panel was created or resized meanwhile.

## 💡 Examples

Captured UI component for the help image.

```matlab
f = uifigure('Visible', 'off', 'Name', 'Panel', 'Position', [100 100 420 260]);
p = uipanel(f, 'Title', 'Settings', 'Position', [80 45 260 170]);
uicheckbox(p, 'Text', 'Enabled', 'Value', true, 'Position', [25 95 120 24]);
uibutton(p, 'Text', 'Apply', 'Position', [25 45 100 28]);
drawnow();
```
<img src="uipanel_example.svg" align="middle"/>
uipanel

```matlab

f = uifigure();
p = uipanel(f, 'Title', 'Options', 'Position', [20 20 260 221]);
b = uibutton(p, 'Text', 'OK', 'Position', [20 20 100 22]);

```


## 🔗 See also

[uifigure](../../../gui/uifigure.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
