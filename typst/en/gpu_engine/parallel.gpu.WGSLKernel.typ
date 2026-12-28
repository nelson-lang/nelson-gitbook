#import "nelson_help.typ": *

= parallel.gpu.WGSLKernel <gpu_engine:parallel.gpu.WGSLKernel>

A compute kernel written in WGSL, run on gpuArray arguments.

== Syntax

- #raw("k = parallel.gpu.WGSLKernel(source)");
- #raw("k = parallel.gpu.WGSLKernel(source, entryPoint)");
- #raw("k = parallel.gpu.WGSLKernel(filename, entryPoint)");
- #raw("[out1, out2, ...] = feval(k, in1, in2, ...)");
- #raw("setConstantMemory(k, name, value, ...)");

== Input argument

/ source: the WGSL source text.
/ filename: a file name ending in .wgsl that holds the source.
/ entryPoint: the name of the compute function to run; it can be left out when the source has only one.
/ in1, in2...: the arguments: gpuArray, or numeric host values sent to the device.

== Output argument

/ k: a parallel.gpu.WGSLKernel object.
/ out1, out2...: the arguments the kernel writes, in the order of their bindings.

== Description

#strong[parallel.gpu.WGSLKernel]; compiles a kernel written in WGSL, the shading language of WebGPU, and runs it on #strong[gpuArray]; arguments with #strong[feval];.

 Argument number n is the storage binding n-1 of group 0: #strong[\@group(0) \@binding(0) var\<storage, read\> x : array\<f32\>;];. Every array holds single precision values; a scalar is an array of one element. A binding declared #strong[read\_write]; is an output: it starts as a copy of its argument and is returned, so the arguments are never modified. A scalar can be passed as a one-element array, or as a constant (see below).

 Properties: #strong[EntryPoint];, #strong[NumRHSArguments]; (number of arguments), #strong[MaxNumLHSArguments]; (number of outputs), #strong[ArgumentTypes]; (#strong['in single vector']; or #strong['inout single vector']; for each argument), #strong[MaxThreadsPerBlock]; (limit of the device), #strong[Source]; (read only); #strong[ThreadBlockSize]; and #strong[GridSize]; (settable).

 #strong[ThreadBlockSize]; is read from the literal #strong[\@workgroup\_size]; of the entry point. When it is changed, #strong[feval]; compiles the source with the new size; it must stay within #strong[MaxThreadsPerBlock]; and the #strong[MaxThreadBlockSize]; of #strong[gpuDevice];. #strong[GridSize]; is the number of workgroups \[x y z\]; when it is empty (the default), the grid has one thread for each element of the first argument.

 A uniform binding of group 0 (#strong[\@group(0) \@binding(n) var\<uniform\> name : T;];) is a constant of the kernel: #strong[setConstantMemory(k, name, value)]; gives its value, which every later #strong[feval]; uses. The bytes of #strong[value]; fill the uniform in order: #strong[single];, #strong[int32]; and #strong[uint32]; as they are, #strong[double]; converted to #strong[single];, #strong[logical]; as #strong[u32];. #strong[feval]; raises an error while a constant has no value.

 A source that does not compile raises an error that holds the message of the WGSL compiler, with the line and the column.


== Example

``````matlab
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
``````


== See also

#nlink(<gpu_engine:gpuArray>)[gpuArray];, #nlink(<gpu_engine:gpuDevice>)[gpuDevice];, #nlink(<gpu_engine:gputimeit>)[gputimeit];, #nlink(<gpu_engine:existsOnGPU>)[existsOnGPU];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
