# inpolygon

Points inside or on the edge of a polygon.

## 📝 Syntax

- in = inpolygon(xq, yq, xv, yv)
- [in, on] = inpolygon(xq, yq, xv, yv)

## 📥 Input argument

- xq, yq - coordinates of the query points: arrays of the same size.
- xv, yv - polygon vertices. <b>NaN</b> separates several loops.

## 📤 Output argument

- in - logical array: <b>true</b> for points inside or on the edge.
- on - logical array: <b>true</b> for points on the edge.

## 📄 Description


<b>[in, on] = inpolygon(xq, yq, xv, yv)</b> tests each query point against the polygon. The polygon is closed automatically. 

Loops separated by <b>NaN</b> are combined with the even-odd rule, so a loop inside another one makes a hole.

## 💡 Example



```matlab
xv = [0 1 1 0];
yv = [0 0 1 1];
[in, on] = inpolygon([0.5 2 1], [0.5 2 0.5], xv, yv)
```


## 🔗 See also

[polyarea](../geometry/polyarea.md), [polyshape](../geometry/polyshape.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
