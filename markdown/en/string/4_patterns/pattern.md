# pattern

Text pattern object.

## 📝 Syntax

- R = pattern(...)

## 📄 Description


<b>pattern</b> Text pattern object. 

Patterns can be stored in an array: <b>p(i)</b> reads elements, <b>p(i) = value</b> replaces them with a pattern or with text, and <b>p(i) = []</b> removes them.

## 💡 Example



```matlab
pat = pattern("abc"); extract("123abc456", pat)
```


## 🔗 See also

[digitsPattern](../../string/4_patterns/digitsPattern.md), [lettersPattern](../../string/4_patterns/lettersPattern.md), [alphanumericsPattern](../../string/4_patterns/alphanumericsPattern.md), [optionalPattern](../../string/4_patterns/optionalPattern.md), [regexpPattern](../../string/5_regular_expressions/regexpPattern.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
