#import "nelson_help.typ": *

= gputimeit <gpu_engine:gputimeit>

Time a function that runs on the GPU.

== Syntax

- #raw("t = gputimeit(f)");
- #raw("t = gputimeit(f, n)");

== Input argument

/ f: a function handle that takes no input argument.
/ n: number of output arguments requested from f (default: 1, or 0 when f returns nothing).

== Output argument

/ t: the typical time, in seconds, to run f once to completion.

== Description

#strong[gputimeit(f)]; calls f several times, waits for the device to finish after each series of calls and returns the median time of one call. The first call, which compiles the GPU kernels, is not timed.

 Unlike #strong[tic]; and #strong[toc]; alone, the result includes the time the device takes to run the work, not only the time to queue it.


== Example

``````matlab
if canUseGPU()
  a = gpuArray(rand(1000, 'single'));
  t = gputimeit(@() a * a)
end
``````


== See also

#nlink(<gpu_engine:gpuDevice>)[gpuDevice];, #nlink(<time:7_timers.timeit>)[timeit];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
