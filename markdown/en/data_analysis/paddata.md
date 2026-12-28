# paddata

Pad data to a given length.

## 📝 Syntax

- B = paddata(A, m)
- B = paddata(A, m, Name, Value)

## 📥 Input argument

- A - an array: numeric, logical, char, string or cell.
- m - target length: a scalar, or a vector with one length per dimension.
- Pattern - <b>'constant'</b> (default), <b>'edge'</b>, <b>'circular'</b>, <b>'flip'</b> or <b>'reflect'</b>.
- FillValue - value used by the <b>'constant'</b> pattern. Default: 0, <b>false</b>, <b>char(0)</b>, a missing string or an empty cell.
- Side - <b>'trailing'</b> (default), <b>'leading'</b> or <b>'both'</b>.
- Dimension - <b>'auto'</b> (default) or the dimensions to operate along.

## 📤 Output argument

- B - the padded array.

## 📄 Description


<b>B = paddata(A, m)</b> appends values so that <b>A</b> has length <b>m</b> along its first non-singleton dimension. Data already longer than <b>m</b> is unchanged. 

<b>'edge'</b> repeats the end values, <b>'circular'</b> repeats the data periodically, <b>'flip'</b> mirrors it including the end values and <b>'reflect'</b> mirrors it without repeating them. 

With <b>'Side', 'both'</b>, <b>floor(r/2)</b> values are added at the start and the rest at the end, <b>r</b> being the number to add.

## 💡 Example



```matlab
paddata(1:3, 5)
paddata(1:3, 8, 'Pattern', 'reflect')
paddata([1 2; 3 4], [3 4], 'FillValue', NaN)
```


## 🔗 See also

[trimdata](../data_analysis/trimdata.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
