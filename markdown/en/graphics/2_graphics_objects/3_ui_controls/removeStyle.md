# removeStyle

Remove styles from a table.

## 📝 Syntax

- removeStyle(t)
- removeStyle(t, orderNumbers)

## 📥 Input argument

- t - a uitable.
- orderNumbers - a positive integer or a vector of positive integers: rows of <b>StyleConfigurations</b>.

## 📄 Description


<b>removeStyle(t)</b> removes every style added with <b>addStyle</b>. 

<b>removeStyle(t, orderNumbers)</b> removes the styles at these rows of <b>t.StyleConfigurations</b>. The remaining styles keep their order and are numbered again from 1. 

An order number larger than the number of styles raises an error.

## 💡 Example



```matlab
f = figure('Position', [100 100 420 180]);
t = uitable(f, 'Data', magic(4), 'Position', [10 10 400 160]);
addStyle(t, uistyle('BackgroundColor', 'y'), 'row', 2);
addStyle(t, uistyle('FontWeight', 'bold'), 'column', 1);
removeStyle(t, 1);
height(t.StyleConfigurations)
removeStyle(t);
height(t.StyleConfigurations)
```


## 🔗 See also

[addStyle](../../../graphics/2_graphics_objects/3_ui_controls/addStyle.md), [uistyle](../../../graphics/2_graphics_objects/3_ui_controls/uistyle.md), [uitable](../../../graphics/2_graphics_objects/3_ui_controls/uitable.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
