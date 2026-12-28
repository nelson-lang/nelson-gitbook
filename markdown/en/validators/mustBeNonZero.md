# mustBeNonZero

Checks that value is not zero.

## 📝 Syntax

- mustBeNonZero(var)
- mustBeNonZero(var, argPosition)
- mustBeNonzero(var)
- mustBeNonzero(var, argPosition)
- C++: void mustBeNonZero(const ArrayOfVector& args, int argPosition)

## 📥 Input argument

- var - a variable: all supported types and classes that implement eq, isnumeric and islogical methods.
- argPosition - a positive integer value: Position of input argument.

## 📄 Description


<b>mustBeNonZero</b> checks that value is not zero or raise an error. 

<b>mustBeNonzero</b> is another spelling of <b>mustBeNonZero</b>: both names call the same function and raise the same error. 

The value is compared with 0 by <b>==</b>, so any type that implements it is accepted (char, duration, ...).

## 💡 Example



```matlab
mustBeNonZero(1)
mustBeNonZero([])
mustBeNonZero(NaN)
mustBeNonZero(0)

```


## 🔗 See also

[isempty](../types/isempty.md), [eq](../operators/eq.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | lower case spelling mustBeNonzero added |
| 2.0.0   | any type that implements == is accepted. |

<!--
## 👤 Author

Allan CORNET
-->
