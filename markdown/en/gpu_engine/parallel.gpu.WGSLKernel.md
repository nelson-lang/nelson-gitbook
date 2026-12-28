# parallel.gpu.WGSLKernel

A compute kernel written in WGSL, run on gpuArray arguments.

## 📝 Syntax

- k = parallel.gpu.WGSLKernel(source)
- k = parallel.gpu.WGSLKernel(source, entryPoint)
- k = parallel.gpu.WGSLKernel(filename, entryPoint)
- [out1, out2, ...] = feval(k, in1, in2, ...)
- setConstantMemory(k, name, value, ...)

## 📥 Input argument

- source - the WGSL source text.
- filename - a file name ending in .wgsl that holds the source.
- entryPoint - the name of the compute function to run; it can be left out when the source has only one.
- in1, in2... - the arguments: gpuArray, or numeric host values sent to the device.

## 📤 Output argument

- k - a parallel.gpu.WGSLKernel object.
- out1, out2... - the arguments the kernel writes, in the order of their bindings.

## 📄 Description


<b>parallel.gpu.WGSLKernel</b> compiles a kernel written in WGSL, the shading language of WebGPU, and runs it on <b>gpuArray</b> arguments with <b>feval</b>. 

Argument number n is the storage binding n-1 of group 0: <b>@group(0) @binding(0) var<storage, read> x : array<f32>;</b>. Every array holds single precision values; a scalar is an array of one element. A binding declared <b>read\_write</b> is an output: it starts as a copy of its argument and is returned, so the arguments are never modified. A scalar can be passed as a one-element array, or as a constant (see below). 

Properties: <b>EntryPoint</b>, <b>NumRHSArguments</b> (number of arguments), <b>MaxNumLHSArguments</b> (number of outputs), <b>ArgumentTypes</b> (<b>'in single vector'</b> or <b>'inout single vector'</b> for each argument), <b>MaxThreadsPerBlock</b> (limit of the device), <b>Source</b> (read only); <b>ThreadBlockSize</b> and <b>GridSize</b> (settable). 

<b>ThreadBlockSize</b> is read from the literal <b>@workgroup\_size</b> of the entry point. When it is changed, <b>feval</b> compiles the source with the new size; it must stay within <b>MaxThreadsPerBlock</b> and the <b>MaxThreadBlockSize</b> of <b>gpuDevice</b>. <b>GridSize</b> is the number of workgroups [x y z]; when it is empty (the default), the grid has one thread for each element of the first argument. 

A uniform binding of group 0 (<b>@group(0) @binding(n) var<uniform> name : T;</b>) is a constant of the kernel: <b>setConstantMemory(k, name, value)</b> gives its value, which every later <b>feval</b> uses. The bytes of <b>value</b> fill the uniform in order: <b>single</b>, <b>int32</b> and <b>uint32</b> as they are, <b>double</b> converted to <b>single</b>, <b>logical</b> as <b>u32</b>. <b>feval</b> raises an error while a constant has no value. 

A source that does not compile raises an error that holds the message of the WGSL compiler, with the line and the column.

## 💡 Example



```matlab
if canUseGPU()
  source = [ ...
    '@group(0) @binding(0) var<storage, read> x : array<f32>;' newline ...
    '@group(0) @binding(1) var<storage, read_write> y : array<f32>;' newline ...
    '@compute @workgroup_size(64)' newline ...
    'fn twice(@builtin(global_invocation_id) gid : vec3<u32>) {' newline ...
    '  let i = gid.x;' newline ...
    '  if (i < arrayLength(&x)) { y[i] = 2.0 * x[i]; }' newline ...
    '}' newline];
  k = parallel.gpu.WGSLKernel(source, 'twice')
  x = gpuArray(single(1:10));
  y = feval(k, x, zeros(1, 10, 'single'))
end
```


## 🔗 See also

[gpuArray](../gpu_engine/gpuArray.md), [gpuDevice](../gpu_engine/gpuDevice.md), [gputimeit](../gpu_engine/gputimeit.md), [existsOnGPU](../gpu_engine/existsOnGPU.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
