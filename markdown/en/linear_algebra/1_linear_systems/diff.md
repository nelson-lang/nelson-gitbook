# diff

Differences and approximate derivatives.

## 📝 Syntax

- Y = diff(X)
- Y = diff(X, n)
- Y = diff(X, n, dim)

## 📥 Input argument

- X - vector or matrix (real or single)
- n - difference order: positive integer scalar or []
- dim - dimension: positive integer scalar

## 📤 Output argument

- Y - difference array: vector or matrix.

## 📄 Description


If <b>X</b> is a vector of length <b>n</b>, result of <b>diff(X)</b> is a vector of first differences<b>X(2) - X(1), ..., X(n) - X(n-1)</b>. 

If <b>X</b> is a matrix, result of <b>diff(X)</b> is a matrix of column differences along the first non-singleton dimension. 

<b>diff(X, n)</b> applies <b>diff</b> <b>n</b> times along that dimension. When <b>n</b> is not lower than its length, the result is empty along it (other dimensions are kept). <b>diff(X, n, dim)</b> works along <b>dim</b>, which can be after the last dimension of <b>X</b> (its length is then 1). 

For a datetime array, <b>diff</b> returns the elapsed time between consecutive elements as a duration array (a daylight saving time change is taken into account). For a duration array, the result keeps the display format of <b>X</b>.

## 💡 Examples



```matlab
h = .01; x = 0:h:pi;
X = sin(x.^2);
R = diff(X)
```
Elapsed time between datetime values.

```matlab
t = datetime(2024, 10, 27, 0, 30, 0, 'TimeZone', 'Europe/Paris') + hours([0 1 2 4]);
d = diff(t)
```


## 🔗 See also

[sum](../../data_analysis/sum.md), [prod](../../data_analysis/prod.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | datetime and duration inputs; an order not lower than the length gives an empty result along the dimension; any dimension after the last one. |

<!--
## 👤 Author

Allan CORNET
-->
