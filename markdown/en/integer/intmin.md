# intmin

Return the smallest integer that can be represented in an integer type.

## 📝 Syntax

- imin = intmin()
- imin = intmin(classname)
- imin = intmin('like', p)

## 📥 Input argument

- classname - a string: by default: int32
- p - an integer array whose class is given to the result.

## 📤 Output argument

- imin - smallest integer

## 📄 Description


<b>imin = intmin(classname)</b> the smallest integer that can be represented in an integer type. 

Supported values for the string <b>classname</b> are: 

'int8' 

'uint8' 

'int16' 

'uint16' 

'int32' 

'uint32' 

'int64' 

'uint64' 

<b>intmin('like', p)</b> returns the value for the integer class of <b>p</b>.

## 💡 Examples



```matlab
A = intmin('int64')
res = class(A)
```


```matlab
A = intmin('uint32')
res = class(C)
```


## 🔗 See also

[intmax](../integer/intmax.md), [class](../types/class.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | 'like' form added. |

<!--
## 👤 Author

Allan CORNET
-->
