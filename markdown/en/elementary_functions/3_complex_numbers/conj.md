# conj

Complex conjugate

## 📝 Syntax

- CZ = conj(M)

## 📥 Input argument

- M - a variable

## 📤 Output argument

- CZ - result of conj: complex conjugate.

## 📄 Description


<b>conj</b> returns the complex conjugate. 

For a <b>tf</b>, <b>ss</b>, or <b>zpk</b> model, <b>conj</b> returns the model with conjugate coefficients.

## 💡 Example



```matlab
x = [1+i,-i;i,2i];
r = conj(x)
```


## 🔗 See also

[real](../../elementary_functions/3_complex_numbers/real.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
