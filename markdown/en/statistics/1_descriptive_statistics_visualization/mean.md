# mean

Mean of array elements.

## 📝 Syntax

- R = mean(M)
- R = mean(M, d)
- R = mean(M, 'all')
- R = mean(M, d, t)
- R = mean(M, 'all', t)
- R = mean(M, d, t, f)
- R = mean(M, 'all', t, f)
- R = mean(M, vecdim, t, f)

## 📥 Input argument

- M - an array of double, single, integers, ...
- d - dimension to operate along: positive integer scalar.
- vecdim - vector of positive integers: dimensions to operate along.
- t - a string: 'default', 'double' or 'native'.
- f - a string: 'includenan' or 'omitnan'.

## 📤 Output argument

- R - Mean of array elements.

## 📄 Description


<b>R = mean(M)</b> returns the mean (average) of the array elements of M. 

The arithmetic mean of a set of values 
$$x_1, x_2, \ldots, x_n$$
 

is defined as: 
$$\bar{x} = \frac{1}{n} \sum_{i=1}^{n} x_i$$
 

where 
$$n$$
 

is the number of elements. 

<b>R = mean(M, vecdim)</b> averages over all the dimensions listed in vecdim: each result is the sum of the selected elements divided by their count. With <b>'omitnan'</b>, NaN values are left out of both. With <b>'native'</b>, an integer mean is computed in double and rounded once to the class of M. 

For a logical M, <b>'native'</b> uses the logical sum, which saturates at true: the result is double, 1/n where any selected element is true and 0 otherwise (for example, <b>mean(logical([1 0 1 1]), 'native')</b> is 0.25). <b>'default'</b> and <b>'double'</b> return the true mean.

## Used function(s)


    median
    mode
    std
    var
  

## 💡 Example



```matlab
M = uint8([10:30:70;20:30:80;30:30:90]);
R = mean(M, 'native')
```


## 🔗 See also

[sum](../../data_analysis/sum.md), [prod](../../data_analysis/prod.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
