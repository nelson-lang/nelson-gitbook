# gpuDeviceTable

Describe the GPU devices in a table.

## 📝 Syntax

- t = gpuDeviceTable()

## 📤 Output argument

- t - a table with one row per device: Index, Name, Vendor, Backend, MaxBufferSize, DeviceAvailable and DeviceSelected.

## 📄 Description


<b>gpuDeviceTable()</b> lists the GPU device in use. Nelson drives one device at a time: the table has one row.

## 💡 Example



```matlab
if canUseGPU()
  t = gpuDeviceTable()
end
```


## 🔗 See also

[gpuDevice](../gpu_engine/gpuDevice.md), [gpuDeviceCount](../gpu_engine/gpuDeviceCount.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
