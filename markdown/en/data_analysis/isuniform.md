# isuniform

Check whether a vector is evenly spaced.

## 📝 Syntax

- tf = isuniform(v)
- [tf, step] = isuniform(v)

## 📥 Input argument

- v - a real numeric or logical vector.

## 📤 Output argument

- tf - a logical scalar: <b>true</b> when the spacing is constant up to round-off.
- step - the spacing, or <b>NaN</b> when <b>v</b> is not evenly spaced.

## 📄 Description


<b>[tf, step] = isuniform(v)</b> returns <b>true</b> when consecutive elements of <b>v</b> differ by the same amount, within a tolerance of four times the floating-point spacing of the largest end value. A vector with fewer than two elements, or with <b>Inf</b> or <b>NaN</b> values, is not uniform. 

<b>step</b> keeps the class of a single precision <b>v</b>, and is a double otherwise.

## 💡 Example



```matlab
[tf, step] = isuniform(0:0.25:1)
isuniform([1 2 4])
```


## 🔗 See also

[issorted](../data_analysis/issorted.md), [linspace](../elementary_functions/1_array_creation_shape/linspace.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
