# anynan

Check whether an array contains NaN values.

## 📝 Syntax

- tf = anynan(A)

## 📥 Input argument

- A - a numeric, char or logical array.

## 📤 Output argument

- tf - a logical scalar: <b>true</b> when <b>A</b> has at least one <b>NaN</b>.

## 📄 Description


<b>tf = anynan(A)</b> returns <b>true</b> when at least one element of <b>A</b> is <b>NaN</b>, including complex values with a <b>NaN</b> part. Integer, char and logical arrays never hold <b>NaN</b>.

## 💡 Example



```matlab
anynan([1 NaN 3])
anynan(int8([1 2]))
```


## 🔗 See also

[anymissing](../data_analysis/anymissing.md), [isnan](../elementary_functions/7_indexing_dimensions/isnan.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
