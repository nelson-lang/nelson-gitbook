#import "nelson_help.typ": *

= gpuDevice <gpu_engine:gpuDevice>

Query the selected GPU device.

== Syntax

- #raw("d = gpuDevice()");
- #raw("d = gpuDevice(index)");
- #raw("wait(d)");
- #raw("reset(d)");

== Output argument

/ d: a parallel.gpu.GPUDevice object describing the selected GPU device.

== Description

#strong[d \= gpuDevice()]; returns a #strong[parallel.gpu.GPUDevice]; object describing the selected GPU device, with the following read-only properties:

 #strong[Index];: the device index.

 #strong[Name];: the adapter name.

 #strong[Vendor];: the hardware vendor.

 #strong[Architecture];: the device architecture.

 #strong[Backend];: the graphics backend in use (Vulkan, Metal or D3D12).

 #strong[MaxBufferSize];: the maximum size in bytes of a single device buffer.

 #strong[MaxThreadsPerBlock];, #strong[MaxThreadBlockSize]; and #strong[MaxGridSize];: the most threads of one workgroup, the most along x, y and z, and the most workgroups along each dimension of one dispatch.

 #strong[AllocatedBytes]; and #strong[PooledBytes];: the bytes held by the gpuArrays alive now, and the bytes kept for reuse. They are counted by Nelson, because the graphics backend reports no free memory.

 #strong[DiskCacheFolder]; and #strong[DiskCacheBytes];: the folder where compiled kernels and measured choices are kept between sessions (in the preferences folder, one subfolder per device), and its size in bytes. With this cache, the first calls of a session skip the kernel compilation.

 #strong[reset(d)]; releases the buffers kept for reuse and the compiled kernels, and empties the disk cache. The gpuArrays are kept.

 #strong[wait(d)]; returns once every command submitted to the device has finished. GPU calls are asynchronous: a timer stopped without #strong[wait(gpuDevice)]; measures the time to queue the work, not to run it. Use #strong[gputimeit]; to time a function.

 An error is raised when no compatible GPU device is available.


== Example

``````matlab
if canUseGPU()
  d = gpuDevice()
  a = gpuArray(rand(2000, 'single'));
  tic; b = a * a; wait(d); toc
end
``````


== See also

#nlink(<gpu_engine:gpuDeviceCount>)[gpuDeviceCount];, #nlink(<gpu_engine:gputimeit>)[gputimeit];, #nlink(<gpu_engine:canUseGPU>)[canUseGPU];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
