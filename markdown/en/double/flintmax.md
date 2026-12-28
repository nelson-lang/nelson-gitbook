# flintmax

Largest consecutive integer in floating-point format.

## 📝 Syntax

- R = flintmax()
- R = flintmax('double')
- R = flintmax('single')
- R = flintmax('like', V)

## 📥 Input argument

- V - an array whose class, complexity and sparsity are given to the result.

## 📤 Output argument

- R - a double or single.

## 📄 Description


<b>flintmax</b> returns largest consecutive integer in floating-point format. 

<b>flintmax('like', V)</b> returns the value for the class of <b>V</b>; a complex or sparse <b>V</b> gives a complex or sparse result.

## 💡 Example



```matlab
flintmax
flintmax('double')
flintmax('like', pi)
flintmax('single')
```


## 🔗 See also

[intmax](../integer/intmax.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | 'like' keeps the complexity and sparsity of the prototype. |

<!--
## 👤 Author

Allan CORNET
-->
