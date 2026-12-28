# mustBeNonpositive

Checks that value is non positive or raise an error.

## 📝 Syntax

- mustBeNonpositive(var)
- mustBeNonpositive(var, argPosition)
- C++: void mustBeNonpositive(const ArrayOfVector& args, int argPosition)

## 📥 Input argument

- var - a variable: all supported types and classes that implement isnumeric, islogical, all, isreal, and le methods.
- argPosition - a positive integer value: Position of input argument.

## 📄 Description


<b>mustBeNonpositive</b> checks that value is non positive or raise an error. 

The value is compared with 0 by the <b><=</b> operator (<b>le</b>), so any type that implements it is accepted (char, duration, ...): there is no numeric, logical or real restriction. Add <b>mustBeNumericOrLogical</b> and <b>mustBeReal</b> to keep one. Empty values are accepted.

## 💡 Example



```matlab
mustBeNonpositive(-1)
mustBeNonpositive(1)
```


## 🔗 See also

[mustBeNonnegative](../validators/mustBeNonnegative.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | any type that implements the comparison is accepted. |

<!--
## 👤 Author

Allan CORNET
-->
