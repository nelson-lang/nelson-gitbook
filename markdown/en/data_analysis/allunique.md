# allunique

Check whether all values are distinct.

## 📝 Syntax

- tf = allunique(A)
- tf = allunique(A, 'rows')

## 📥 Input argument

- A - an array, a cell array of character vectors or a string array.
- 'rows' - compares rows instead of elements.

## 📤 Output argument

- tf - a logical scalar: <b>true</b> when no value (or row) appears twice.

## 📄 Description


<b>tf = allunique(A)</b> returns <b>true</b> when every element of <b>A</b> is distinct. <b>NaN</b> values are all distinct, and an empty array gives <b>true</b>. 

<b>tf = allunique(A, 'rows')</b> compares the rows of <b>A</b>.

## 💡 Example



```matlab
allunique([1 2 3])
allunique([1 2 2])
```


## 🔗 See also

[numunique](../data_analysis/numunique.md), [unique](../data_analysis/unique.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
