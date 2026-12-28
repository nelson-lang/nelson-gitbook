# mustBeInteger

Checks that value is integer or raise an error.

## 📝 Syntax

- mustBeInteger(var)
- mustBeInteger(var, argPosition)
- C++: void mustBeInteger(const ArrayOfVector& args, int argPosition)

## 📥 Input argument

- var - a variable: all supported types and classes that implement isnumeric, islogical, all, isreal, eq and floor methods.
- argPosition - a positive integer value: Position of input argument.

## 📄 Description


<b>mustBeInteger</b> checks that value is integer or raise an error. 

The check uses <b>isfinite</b>, <b>floor</b> and <b>==</b>, so any type that implements them is accepted (char, duration, ...): there is no numeric, logical or real restriction. Empty values are accepted.

## 💡 Example



```matlab
mustBeInteger(-1)
mustBeInteger(Inf)
```


## 🔗 See also

[mustBeNumeric](../validators/mustBeNumeric.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | any type that implements isfinite, floor and == is accepted. |

<!--
## 👤 Author

Allan CORNET
-->
