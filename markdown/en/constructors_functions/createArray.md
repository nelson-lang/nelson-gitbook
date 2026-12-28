# createArray

Create an array filled with a value.

## 📝 Syntax

- A = createArray(n)
- A = createArray(sz1, ..., szN)
- A = createArray(sz)
- A = createArray(..., classname)
- A = createArray(..., 'like', p)
- A = createArray(..., 'FillValue', v)

## 📥 Input argument

- n, sz1, ..., szN, sz - size: n gives n-by-n, a list of sizes or a size vector. Negative sizes become 0.
- classname - class of the result: a numeric class, <b>'logical'</b>, <b>'char'</b>, <b>'string'</b> or <b>'cell'</b>.
- p - prototype given with <b>'like'</b>: the result has its class, complexity and gpuArray location.
- FillValue - value of every element. Default: 0, <b>false</b>, <b>char(0)</b>, a missing string or an empty cell.

## 📤 Output argument

- A - the new array.

## 📄 Description


<b>A = createArray(sz)</b> returns an array of zeros of size <b>sz</b>. 

The class comes from <b>classname</b>, from the prototype given with <b>'like'</b>, or else from <b>FillValue</b>. When a class is given, <b>FillValue</b> is converted to it, with saturation for integer classes.

## 💡 Example



```matlab
createArray(2, 3)
createArray(1, 3, 'int8', 'FillValue', 300)
createArray(1, 2, 'FillValue', "x")
```


## 🔗 See also

[zeros](../constructors_functions/zeros.md), [ones](../constructors_functions/ones.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
