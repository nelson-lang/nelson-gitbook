# mustBeNegative

Checks that value is negative or raise an error.

## 📝 Syntax

- mustBeNegative(var)
- mustBeNegative(var, argPosition)
- C++: void mustBeNegative(const ArrayOfVector& args, int argPosition)

## 📥 Input argument

- var - a variable: all supported types and classes that implement isnumeric, islogical, all, isreal, and lt methods.
- argPosition - a positive integer value: Position of input argument.

## 📄 Description


<b>mustBeNegative</b> checks that value is negative or raise an error. 

The value is compared with 0 by the <b><</b> operator (<b>lt</b>), so any type that implements it is accepted (char, duration, ...): there is no numeric, logical or real restriction. Add <b>mustBeNumericOrLogical</b> and <b>mustBeReal</b> to keep one. Empty values are accepted.

## 💡 Example



```matlab
mustBeNegative(-1)
mustBeNegative(1)
```


## 🔗 See also

[mustBePositive](../validators/mustBePositive.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | any type that implements the comparison is accepted. |

<!--
## 👤 Author

Allan CORNET
-->
