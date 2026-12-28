# eps

Creates an epsilon (machine precision)

## 📝 Syntax

- d = eps
- d = eps(X)
- d = eps('double')
- d = eps('single')
- d = eps('like', p)

## 📥 Input argument

- X - a double or single array (real or complex, full or sparse).
- p - an array whose class, complexity and sparsity are given to the result.

## 📤 Output argument

- d - a double or single: the spacing of floating-point numbers.

## 📄 Description


<b>eps</b> returns the machine precision 2^(-52) for double and 2^(-23) for single. 

eps(Inf), eps(-Inf) and eps(NaN) return NaN. 

<b>eps(X)</b> returns, element by element, the distance from <b>abs(X)</b> to the next larger number of the same class; the result is real and full, with the size of <b>X</b>. 

<b>eps('like', p)</b> returns the value for the class of <b>p</b>; a complex or sparse <b>p</b> gives a complex or sparse result.

## 💡 Examples



```matlab
eps
```


```matlab
eps('double')
```


```matlab
eps('single')
```


## 🔗 See also

[double](../double/double.md), [single](../single/single.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | eps(X) on arrays and the 'like' form added. |

<!--
## 👤 Author

Allan CORNET
-->
