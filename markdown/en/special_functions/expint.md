# expint

Exponential integral.

## 📝 Syntax

- Y = expint(X)

## 📥 Input argument

- X - a real or complex single or double array.

## 📤 Output argument

- Y - an array of the size and class of <b>X</b>.

## 📄 Description


<b>Y = expint(X)</b> evaluates the exponential integral <b>E1(x)</b>, the integral of <b>exp(-t) / t</b> from <b>x</b> to infinity, extended to complex values. 

For negative real values the result is complex with an imaginary part of <b>-pi</b>. <b>expint(0)</b> is <b>Inf</b>. 

A power series is used near the origin and on the left half plane, and a continued fraction elsewhere.

## 💡 Example



```matlab
expint([0.5 1 2])
expint(-1)
expint(1 + 2i)
```


## 🔗 See also

[gammainc](../special_functions/gammainc.md), [exp](../elementary_functions/2_elementary_math/exp.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
