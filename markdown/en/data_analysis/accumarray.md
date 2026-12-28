# accumarray

Construct array by accumulation.

## 📝 Syntax

- A = accumarray(subs, val)
- A = accumarray(subs, val, sz)
- A = accumarray(subs, val, sz, fun)
- A = accumarray(subs, val, sz, fun, fillval)
- A = accumarray(subs, val, sz, fun, fillval, issparse)

## 📥 Input argument

- subs - subscripts: column vector, matrix of positive integers (one column per dimension) or cell array of index vectors.
- val - values to accumulate: vector or scalar, numeric, logical or char.
- sz - size of the output: row vector or [].
- fun - accumulation function: function handle (default @sum).
- fillval - value for empty positions (default 0): a scalar of the output class, or a scalar cell for a cell output.
- issparse - logical scalar: true returns a sparse array (double or single values, zero fill).

## 📤 Output argument

- A - accumulated array.

## 📄 Description


<b>accumarray(subs, val)</b> groups the elements of <b>val</b> by the subscripts in <b>subs</b> and applies <b>@sum</b> to each group. 

Each row of <b>subs</b> is the position in the output where the corresponding value of <b>val</b> is accumulated. 

<b>fun</b> replaces the default sum, and <b>fillval</b> sets the value of positions that receive no contribution. 

Output class: the default sum returns <b>single</b> for single values and <b>double</b> for every other class (integer sums do not saturate). With <b>fun</b>, the output takes the class of the values returned by <b>fun</b>, which receives each group with the class of <b>val</b>; every call must return a scalar of the same class. A function returning a scalar cell gives a cell array. 

<b>fillval</b> must have the class of the output. When no group is formed, <b>fun</b> is never called and the output takes the class of <b>fillval</b> (double by default).

## 💡 Example



```matlab
accumarray([1;2;1;3], [10;20;30;40])
accumarray([1;1;2], [3;5;7], [], @max)
class(accumarray([1;2;1], single([1;2;3])))
accumarray([1;2;1], int8([1;2;3]), [], @max)
```


## 🔗 See also

[sum](../data_analysis/sum.md), [unique](../data_analysis/unique.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
