# gobjects

Create an array of graphics placeholders.

## 📝 Syntax

- h = gobjects()
- h = gobjects(n)
- h = gobjects(sz)
- h = gobjects(sz1, ..., szN)

## 📥 Input argument

- n - a nonnegative integer: gives an n-by-n array.
- sz - a row vector of nonnegative integers: the size of the array. An empty value gives a 0-by-0 array.
- sz1, ..., szN - nonnegative integer scalars: the size of each dimension.

## 📤 Output argument

- h - an array of class nelson.graphics.GraphicsPlaceholder.

## 📄 Description


<b>h = gobjects(...)</b> returns an array filled with placeholder graphics objects. It is the graphics counterpart of <b>zeros</b>: use it to preallocate an array that will later receive graphics objects, for example in a loop. 

<b>gobjects()</b> returns a 1-by-1 array. The sizes follow the same rules as <b>zeros</b>. 

A placeholder is not a valid graphics object: <b>isgraphics</b> and <b>ishandle</b> return false for it. Once real graphics objects are stored in the array, its class changes to the common class of its elements. 

A size that is negative or not an integer, or a size argument that is not a row vector, raises the error <b>Nelson:gobjects:invalidDimensions</b>.

## 💡 Example



```matlab
f = figure('Visible', 'off');
h = gobjects(1, 3);
class(h)
isgraphics(h)
for k = 1:3
  h(k) = text(0.2, 0.25 * k, sprintf('line %d', k));
end
class(h)
isgraphics(h)
```


## 🔗 See also

[isgraphics](../../../graphics/2_graphics_objects/1_object_management/isgraphics.md), [ishandle](../../../types/ishandle.md), [zeros](../../../constructors_functions/zeros.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
