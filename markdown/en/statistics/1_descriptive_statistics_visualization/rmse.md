# rmse

Root mean square error.

## 📝 Syntax

- E = rmse(F, A)
- E = rmse(F, A, dim)
- E = rmse(F, A, 'all')
- E = rmse(..., nanflag)
- E = rmse(..., 'Weights', w)

## 📥 Input argument

- F - forecast values: a single or double array.
- A - actual values: a single or double array compatible with <b>F</b>.
- dim - dimension to operate along, or <b>'all'</b>.
- nanflag - <b>'includenan'</b> (default) or <b>'omitnan'</b>.
- w - weights given with <b>'Weights'</b>: a vector along <b>dim</b> or an array of the size of the data.

## 📤 Output argument

- E - the root mean square error along <b>dim</b>, single when an input is single.

## 📄 Description


<b>E = rmse(F, A)</b> returns <b>sqrt(mean(abs(F - A).^2))</b> along the first dimension whose size is not 1. <b>F</b> and <b>A</b> follow implicit expansion. 

With <b>'Weights', w</b>, the mean is weighted: <b>sqrt(sum(w .\* abs(F - A).^2) / sum(w))</b>. <b>'omitnan'</b> ignores <b>NaN</b> errors and their weights.

## 💡 Example



```matlab
rmse([1 2 3], [1 2 4])
rmse([1 2; 3 4], [2 2; 3 6], 2)
```


## 🔗 See also

[mape](../../statistics/1_descriptive_statistics_visualization/mape.md), [mean](../../statistics/1_descriptive_statistics_visualization/mean.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
