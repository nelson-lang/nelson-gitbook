#import "nelson_help.typ": *

= existsOnGPU <gpu_engine:existsOnGPU>

Check that a value is a gpuArray that lives on the device.

== Syntax

- #raw("tf = existsOnGPU(x)");

== Input argument

/ x: any value.

== Output argument

/ tf: true when x is a gpuArray whose data is still on the device.

== Description

#strong[existsOnGPU(x)]; returns #strong[true]; for a valid #strong[gpuArray]; and #strong[false]; for any other value, including a gpuArray handle that is no longer valid.


== Example

``````matlab
if canUseGPU()
  g = gpuArray(single(1:3));
  existsOnGPU(g)
  existsOnGPU(1:3)
end
``````


== See also

#nlink(<gpu_engine:isgpuarray>)[isgpuarray];, #nlink(<gpu_engine:gpuArray>)[gpuArray];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
