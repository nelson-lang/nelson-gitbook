#import "../nelson_help.typ": *

= Memory <nflow_blocks:discrete.Memory>


#block-icon(image("Memory.svg"))

Outputs its input from the previous major step.

== Syntax

- #raw("Block type: Memory");

== Input argument

/ u: Numeric signal u (scalar or vector).

== Output argument

/ y: The input of the previous major step.

== Description

Outputs its input from the previous major step.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Discrete blocks], 
  [Type], [#raw("Memory");], 
  [Label], [Memory], 
)
  #strong[Description];

 The block holds its input for one major step: its output is the input of the previous major step, and InitialCondition at the first step. It has no direct feedthrough, so it breaks an algebraic loop.

 With InheritSampleTime on, the block takes the sample time of the block that drives its input when that block declares a positive SampleTime, and then delays by one sample of that rate. Only the direct driver is looked at: a driver that inherits its own rate, or a driver in another subsystem level, leaves the block running at every major step.

 #strong[Parameters];

 

#table(
  columns: 3,
  table.header([Parameter], [Default value], [Description], ),
  [#raw("InitialCondition");], [0], [Output at the first step: a scalar, or one value per element of the signal.], 
  [#raw("InheritSampleTime");], [off], [off: the block runs at every major step; on: it takes the positive sample time of its driver.], 
)
 #strong[Algorithms];

 

- INIT loads InitialCondition; an InitialCondition whose length is neither 1 nor the signal width is an error.
- OUTPUT writes the stored value; UPDATE stores the current input (at each sample hit of the inherited rate when there is one). #strong[Equation or Rule];

 #latex("y_n = u_{n-1}, \\quad y_0 = InitialCondition"); #strong[Extended Capabilities];

 Code generation: supported for C and Rust.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/discrete/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/discrete/Memory.cpp", title: "Runtime")


== See also

#nlink(<nflow_blocks:discrete.UnitDelay>)[UnitDelay];, #nlink(<nflow_blocks:discrete.Delay>)[Delay];, #nlink(<nflow_blocks:discrete.ZeroOrderHold>)[ZeroOrderHold];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
