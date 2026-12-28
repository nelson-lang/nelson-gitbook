# findfigs

Find visible figures placed off screen.

## 📝 Syntax

- h = findfigs()

## 📤 Output argument

- h - a column vector of figure objects, empty (0-by-1) when there is none.

## 📄 Description


<b>h = findfigs()</b> returns the figures that are visible but cannot be seen because they lie completely outside the screen. 

A figure is reported when its <b>Visible</b> property is 'on' and its <b>Position</b> rectangle does not overlap the <b>ScreenSize</b> rectangle of the root object. Hidden figures are never reported. 

<b>findfigs</b> only reports the figures: it does not move them. Set their <b>Position</b> property to bring them back on screen.

## 💡 Example



```matlab
f = figure('Visible', 'off', 'Position', [-2000 -2000 300 200]);
isempty(findfigs())
f.Visible = 'on';
h = findfigs();
any(h == f)
f.Position = [100 100 300 200];
isempty(findfigs())
```


## 🔗 See also

[figure](../../../graphics/2_graphics_objects/1_object_management/figure.md), [groot](../../../graphics/2_graphics_objects/1_object_management/groot.md), [findall](../../../graphics/2_graphics_objects/1_object_management/findall.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
