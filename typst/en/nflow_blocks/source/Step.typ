#import "../nelson_help.typ": *

= Step <nflow_blocks:source.Step>


#block-icon(image("Step.svg"))

Steps from an initial value to a final value at a given time.

== Syntax

- #raw("Block type: Step");

== Output argument

/ y: Before for t \< Time, After for t \>\= Time.

== Description

Steps from an initial value to a final value at a given time.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Source blocks], 
  [Type], [#raw("Step");], 
  [Label], [Step], 
)
  #strong[Description];

 The block outputs Before until the step time Time, then After. With the default values (Time 0, Before 0, After 1) it is the unit step.

 SampleTime 0 (or -1) gives a continuous output that switches exactly at Time: the variable-step solvers stop on that instant. A positive SampleTime gives a sampled output: the value changes at the first sample hit at or after Time and is held between hits. SampleTime inf gives a constant output, the value at the start time.

 #strong[Parameters];

 

#table(
  columns: 3,
  table.header([Parameter], [Default value], [Description], ),
  [#raw("Time");], [0], [Step time, in seconds.], 
  [#raw("Before");], [0], [Initial value: the output for t \< Time.], 
  [#raw("After");], [1], [Final value: the output for t \>\= Time.], 
  [#raw("SampleTime");], [0], [0 or -1: continuous output; positive: sampled output; inf: constant output.], 
)
 #strong[Algorithms];

 

- OUTPUT writes Before or After; ZERO\_CROSSING reports the switching instant to the variable-step solvers.
- With a positive SampleTime Ts, the last sample hit is t0 + floor((t - t0)\/Ts)\*Ts (t0 the start time) and the output is After once that hit has reached Time.
- Time, Before and After are tunable from a dashboard in the generated code. #strong[Equation or Rule];

 #latex("y(t) = \\begin{cases} Before, & t < Time \\\\ After, & t \\ge Time \\end{cases}"); #strong[Extended Capabilities];

 Code generation: supported for C and Rust.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/source/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/source/Step.cpp", title: "Runtime")


== See also

#nlink(<nflow_blocks:source.Ramp>)[Ramp];, #nlink(<nflow_blocks:source.impulse>)[impulse];, #nlink(<nflow_blocks:source.Constant>)[Constant];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [Before, After and SampleTime parameters],
)

// Author: Allan CORNET
