# gpuDevice

Query the selected GPU device.

## 📝 Syntax

- d = gpuDevice()
- d = gpuDevice(index)
- wait(d)
- reset(d)

## 📤 Output argument

- d - a parallel.gpu.GPUDevice object describing the selected GPU device.

## 📄 Description


<b>d = gpuDevice()</b> returns a <b>parallel.gpu.GPUDevice</b> object describing the selected GPU device, with the following read-only properties: 

<b>Index</b>: the device index. 

<b>Name</b>: the adapter name. 

<b>Vendor</b>: the hardware vendor. 

<b>Architecture</b>: the device architecture. 

<b>Backend</b>: the graphics backend in use (Vulkan, Metal or D3D12). 

<b>MaxBufferSize</b>: the maximum size in bytes of a single device buffer. 

<b>MaxThreadsPerBlock</b>, <b>MaxThreadBlockSize</b> and <b>MaxGridSize</b>: the most threads of one workgroup, the most along x, y and z, and the most workgroups along each dimension of one dispatch. 

<b>AllocatedBytes</b> and <b>PooledBytes</b>: the bytes held by the gpuArrays alive now, and the bytes kept for reuse. They are counted by Nelson, because the graphics backend reports no free memory. 

<b>DiskCacheFolder</b> and <b>DiskCacheBytes</b>: the folder where compiled kernels and measured choices are kept between sessions (in the preferences folder, one subfolder per device), and its size in bytes. With this cache, the first calls of a session skip the kernel compilation. 

<b>reset(d)</b> releases the buffers kept for reuse and the compiled kernels, and empties the disk cache. The gpuArrays are kept. 

<b>wait(d)</b> returns once every command submitted to the device has finished. GPU calls are asynchronous: a timer stopped without <b>wait(gpuDevice)</b> measures the time to queue the work, not to run it. Use <b>gputimeit</b> to time a function. 

An error is raised when no compatible GPU device is available.

## 💡 Example



```matlab
if canUseGPU()
  d = gpuDevice()
  a = gpuArray(rand(2000, 'single'));
  tic; b = a * a; wait(d); toc
end
```


## 🔗 See also

[gpuDeviceCount](../gpu_engine/gpuDeviceCount.md), [gputimeit](../gpu_engine/gputimeit.md), [canUseGPU](../gpu_engine/canUseGPU.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
