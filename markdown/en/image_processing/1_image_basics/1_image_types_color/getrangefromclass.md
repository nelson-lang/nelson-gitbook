# getrangefromclass

Default display range of an image class.

## 📝 Syntax

- range = getrangefromclass(I)

## 📥 Input argument

- I - a numeric or logical image.

## 📤 Output argument

- range - a 1-by-2 double vector.

## 📄 Description


<b>range = getrangefromclass(I)</b> returns <b>[0 1]</b> for double, single and logical images, and <b>[intmin intmax]</b> of the class for integer images.

## 💡 Example



```matlab
getrangefromclass(uint8(1))
getrangefromclass(int16(1))
```


## 🔗 See also

[intmax](../../../integer/intmax.md), [intmin](../../../integer/intmin.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
