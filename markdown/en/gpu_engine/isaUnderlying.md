# isaUnderlying

Check the class of the data held by a gpuArray.

## 📝 Syntax

- tf = isaUnderlying(G, typename)

## 📥 Input argument

- G - a gpuArray.
- typename - a class name, or <b>'numeric'</b>, <b>'float'</b> or <b>'integer'</b>.

## 📤 Output argument

- tf - a logical scalar.

## 📄 Description


<b>tf = isaUnderlying(G, typename)</b> returns <b>true</b> when the values stored on the device are of class <b>typename</b> or of the given category, like <b>isUnderlyingType(G, typename)</b>.

## 💡 Example



```matlab
isaUnderlying(gpuArray(single(1)), 'float')
```


## 🔗 See also

[classUnderlying](../gpu_engine/classUnderlying.md), [isUnderlyingType](../types/isUnderlyingType.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
