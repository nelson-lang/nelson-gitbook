#import "nelson_help.typ": *

= gpurng <gpu_engine:gpurng>

Control the random numbers drawn on the GPU.

== Syntax

- #raw("gpurng(seed)");
- #raw("gpurng('default')");
- #raw("gpurng('shuffle')");
- #raw("gpurng(settings)");
- #raw("settings = gpurng");
- #raw("previous = gpurng(seed)");

== Input argument

/ seed: a non-negative integer below 2^32.
/ settings: a structure returned by gpurng: its Seed and State fields restore the stream.

== Output argument

/ settings: a structure with the fields Type ('CounterHash'), Seed and State.

== Description

#strong[rand]; and #strong[randn]; called with #strong['gpuArray']; draw their numbers from a counter-based generator: the value of an element depends only on the seed, the call number and the position of the element, never on the size of the array or on how the work is shared between threads.

 #strong[gpurng(seed)]; starts the stream of a seed; the same seed gives the same numbers. #strong[gpurng('default')]; is #strong[gpurng(0)];, the stream the module starts from. #strong[gpurng('shuffle')]; seeds from the clock. #strong[settings \= gpurng]; saves the stream and #strong[gpurng(settings)]; restores it.

 The stream is not the one of the host #strong[rand];: the numbers differ from the host ones for the same seed.


== Example

``````matlab
if canUseGPU()
  gpurng(7);
  a = gather(rand(3, 1, 'gpuArray'));
  gpurng(7);
  b = gather(rand(3, 1, 'gpuArray'));
  isequal(a, b)
end
``````


== See also

#nlink(<gpu_engine:gpuArray>)[gpuArray];, #nlink(<gpu_engine:gpuDevice>)[gpuDevice];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
