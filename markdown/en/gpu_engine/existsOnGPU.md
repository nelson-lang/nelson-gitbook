# existsOnGPU

Check that a value is a gpuArray that lives on the device.

## 📝 Syntax

- tf = existsOnGPU(x)

## 📥 Input argument

- x - any value.

## 📤 Output argument

- tf - true when x is a gpuArray whose data is still on the device.

## 📄 Description


<b>existsOnGPU(x)</b> returns <b>true</b> for a valid <b>gpuArray</b> and <b>false</b> for any other value, including a gpuArray handle that is no longer valid.

## 💡 Example



```matlab
if canUseGPU()
  g = gpuArray(single(1:3));
  existsOnGPU(g)
  existsOnGPU(1:3)
end
```


## 🔗 See also

[isgpuarray](../gpu_engine/isgpuarray.md), [gpuArray](../gpu_engine/gpuArray.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
