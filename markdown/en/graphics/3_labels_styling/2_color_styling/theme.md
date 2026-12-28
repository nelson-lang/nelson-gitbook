# theme

Set the color theme of a figure.

## 📝 Syntax

- theme(themename)
- theme(f, themename)
- theme(f, t)
- t = theme(...)

## 📥 Input argument

- themename - a string: 'light' or 'dark'.
- f - a graphics object. Target figure. If a non-figure object is given, its ancestor figure is used. If omitted, the current figure is used.
- t - a theme object, as returned by the <b>Theme</b> property of a figure.

## 📤 Output argument

- t - the theme object applied to the figure.

## 📄 Description


<b>theme</b> sets the color theme of a figure to <b>'light'</b> or <b>'dark'</b>. 

Applying a theme updates the <b>Theme</b> property of the figure and the colors of the figure and its children that use theme-managed colors. 

With no figure argument, the theme is applied to the current figure returned by <b>gcf</b>. 

UI components follow the theme too, inside panels, button groups and tabs: the <b>BackgroundColor</b>, <b>ForegroundColor</b> and <b>FontColor</b> of uicontrols, uipanels, uibuttongroups, uitabs and uitables. Under the dark theme, buttons, text and containers take a dark gray background, edit fields, popup menus, list boxes and table cells a near black one, and text a light gray. The background of a uicontrol follows its <b>Style</b>. 

A color set by the user, at creation or later, is kept when the theme changes, even when it equals a default value. Panel borders do not change. 

The tab bar of a uitabgroup and the column and row headers of a uitable are drawn with the colors of the theme. A tab title takes the <b>ForegroundColor</b> of its tab; the <b>BackgroundColor</b> of a tab colors its page and its button while it is selected. The area of a uitable below the last row takes the first row color of <b>BackgroundColor</b>.

## 💡 Examples

Apply a dark theme to a figure.

```matlab
f = figure();
surf(peaks);
theme(f, 'dark');

```
Query the theme applied to the current figure.

```matlab
f = figure();
t = theme('light')

```
UI components follow the dark theme; a color set by the user is kept.

```matlab
f = figure('Theme', 'dark');
tg = uitabgroup(f, 'Position', [0 0.5 1 0.5]);
t1 = uitab(tg, 'Title', 'Data');
t2 = uitab(tg, 'Title', 'Notes', 'ForegroundColor', [1 1 0]);
tb = uitable(t1, 'Data', magic(3));
p = uipanel(f, 'Position', [0 0 1 0.5]);
b = uicontrol(p, 'Style', 'pushbutton', 'String', 'Go', 'Position', [10 10 60 25]);
m = uicontrol(p, 'Style', 'popupmenu', 'String', {'a', 'b'}, 'Position', [80 10 60 25]);
b.BackgroundColor
m.BackgroundColor
tb.BackgroundColor
t2.ForegroundColor

```


## 🔗 See also

[figure](../../../graphics/2_graphics_objects/1_object_management/figure.md), [gcf](../../../graphics/2_graphics_objects/1_object_management/gcf.md), [colororder](../../../graphics/3_labels_styling/2_color_styling/colororder.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
