# mape

Mean absolute percentage error.

## 📝 Syntax

- E = mape(F, A)
- E = mape(F, A, dim)
- E = mape(F, A, 'all')
- E = mape(..., nanflag)
- E = mape(..., 'Weights', w)

## 📥 Input argument

- F - forecast values: a single or double array.
- A - actual values: a single or double array compatible with <b>F</b>.
- dim - dimension to operate along, or <b>'all'</b>.
- nanflag - <b>'includenan'</b> (default) or <b>'omitnan'</b>.
- w - weights given with <b>'Weights'</b>: a vector along <b>dim</b> or an array of the size of the data.

## 📤 Output argument

- E - the mean absolute percentage error along <b>dim</b>, in percent.

## 📄 Description


<b>E = mape(F, A)</b> returns <b>100 \* mean(abs((A - F) ./ A))</b> along the first dimension whose size is not 1. A zero actual value with a nonzero error gives <b>Inf</b>. 

The dimension, <b>'all'</b>, <b>nanflag</b> and <b>'Weights'</b> options work as for <b>rmse</b>.

## 💡 Example



```matlab
mape([1 2 4], [1 2 3])
```


## 🔗 See also

[rmse](../../statistics/1_descriptive_statistics_visualization/rmse.md), [mean](../../statistics/1_descriptive_statistics_visualization/mean.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
