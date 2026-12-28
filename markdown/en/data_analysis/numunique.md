# numunique

Number of distinct values.

## 📝 Syntax

- n = numunique(A)
- n = numunique(A, 'rows')

## 📥 Input argument

- A - an array, a cell array of character vectors or a string array.
- 'rows' - counts distinct rows instead of distinct elements.

## 📤 Output argument

- n - a double scalar: the number of distinct values (or rows).

## 📄 Description


<b>n = numunique(A)</b> returns the number of distinct elements of <b>A</b>. Every <b>NaN</b> value counts as distinct. 

<b>n = numunique(A, 'rows')</b> returns the number of distinct rows of <b>A</b>.

## 💡 Example



```matlab
numunique([1 2 2 NaN NaN])
numunique([1 2; 1 2], 'rows')
```


## 🔗 See also

[allunique](../data_analysis/allunique.md), [unique](../data_analysis/unique.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
