# isUnderlyingType

Check the underlying data type.

## 📝 Syntax

- tf = isUnderlyingType(X, typename)

## 📥 Input argument

- X - any value.
- typename - a class name, or a category: <b>'numeric'</b>, <b>'float'</b> or <b>'integer'</b>.

## 📤 Output argument

- tf - a logical scalar.

## 📄 Description


<b>tf = isUnderlyingType(X, typename)</b> returns <b>true</b> when <b>underlyingType(X)</b> is <b>typename</b>, or belongs to the given category. For a gpuArray the type of the data on the device is used.

## 💡 Example



```matlab
isUnderlyingType(single(1), 'float')
isUnderlyingType(int8(1), 'single')
```


## 🔗 See also

[underlyingType](../types/underlyingType.md), [isa](../types/isa.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
