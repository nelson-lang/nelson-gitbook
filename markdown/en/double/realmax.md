# realmax

Largest positive floating-point number.

## 📝 Syntax

- R = realmax()
- R = realmax('double')
- R = realmax('single')
- R = realmax('like', p)

## 📥 Input argument

- p - an array whose class, complexity and sparsity are given to the result.

## 📤 Output argument

- R - a double or single.

## 📄 Description


<b>realmax</b> returns largest positive floating-point number. 

<b>realmax('like', p)</b> returns the value for the class of <b>p</b>; a complex or sparse <b>p</b> gives a complex or sparse result.

## 💡 Example



```matlab
realmax
realmax('double')
realmax('single')
```


## 🔗 See also

[intmax](../integer/intmax.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | 'like' form added. |

<!--
## 👤 Author

Allan CORNET
-->
