# trimdata

Trim data to a given length.

## 📝 Syntax

- B = trimdata(A, m)
- B = trimdata(A, m, Name, Value)

## 📥 Input argument

- A - an array: numeric, logical, char, string or cell.
- m - target length: a scalar, or a vector with one length per dimension.
- Side - <b>'trailing'</b> (default), <b>'leading'</b> or <b>'both'</b>.
- Dimension - <b>'auto'</b> (default) or the dimensions to operate along.

## 📤 Output argument

- B - the trimmed array.

## 📄 Description


<b>B = trimdata(A, m)</b> removes trailing elements so that <b>A</b> has length <b>m</b> along its first non-singleton dimension. Data already shorter than <b>m</b> is unchanged. 

When <b>m</b> is a vector, <b>m(k)</b> is the length along dimension <b>k</b>. 

With <b>'Side', 'leading'</b> the first elements are removed. With <b>'both'</b>, <b>floor(r/2)</b> elements are removed at the start and the rest at the end, <b>r</b> being the number to remove.

## 💡 Example



```matlab
trimdata(1:6, 4)
trimdata(1:6, 3, 'Side', 'both')
trimdata(magic(4), [2 3])
```


## 🔗 See also

[paddata](../data_analysis/paddata.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
