# classUnderlying

Class of the data held by a gpuArray.

## 📝 Syntax

- c = classUnderlying(G)

## 📥 Input argument

- G - a gpuArray.

## 📤 Output argument

- c - a character vector.

## 📄 Description


<b>c = classUnderlying(G)</b> returns the class of the values stored on the device, the same as <b>underlyingType(G)</b>.

## 💡 Example



```matlab
classUnderlying(gpuArray(single(1)))
```


## 🔗 See also

[isaUnderlying](../gpu_engine/isaUnderlying.md), [underlyingType](../types/underlyingType.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
