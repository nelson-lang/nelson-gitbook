# realmin

Smallest positive floating-point number.

## 📝 Syntax

- R = realmin()
- R = realmin('double')
- R = realmin('single')
- R = realmin('like', p)

## 📥 Input argument

- p - an array whose class, complexity and sparsity are given to the result.

## 📤 Output argument

- R - a double or single.

## 📄 Description


<b>realmin</b> returns smallest positive floating-point number. 

<b>realmin('like', p)</b> returns the value for the class of <b>p</b>; a complex or sparse <b>p</b> gives a complex or sparse result.

## 💡 Example



```matlab
realmin
realmin('double')
realmin('single')
```


## 🔗 See also

[realmax](../double/realmax.md), [intmin](../integer/intmin.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.10.0   | initial version |
| 2.0.0   | 'like' form added. |

<!--
## 👤 Author

Allan CORNET
-->
