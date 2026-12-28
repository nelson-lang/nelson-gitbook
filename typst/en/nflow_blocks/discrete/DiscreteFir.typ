#import "../nelson_help.typ": *

= DiscreteFir <nflow_blocks:discrete.DiscreteFir>


#block-icon(image("DiscreteFir.svg"))

Finite impulse response filter: y(k) \= h0 u(k) + h1 u(k-1) + ... + hn u(k-n).

== Syntax

- #raw("Block type: DiscreteFir");

== Input argument

/ input ports: 1 input port: the signal to filter (scalar or vector, element by element).

== Output argument

/ output ports: 1 output port, of the width of the input.

== Description

Finite impulse response filter: y(k) \= h0 u(k) + h1 u(k-1) + ... + hn u(k-n).

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Discrete blocks], 
  [Type], [#raw("DiscreteFir");], 
  [Label], [Discrete FIR Filter], 
)
  #strong[Description];

 Coefficients are the impulse response h0, h1, ..., hn, in ascending powers of z^-1 (direct form). The block is the DiscreteFilter of numerator Coefficients and denominator 1.

 The block runs the kernel of DiscreteTransferFcn: its parameters become a transfer function in z (normalized by the leading denominator coefficient), evaluated by the direct form I recurrence at each sample hit and held between the hits. The output reads the current input (direct feedthrough when the leading numerator coefficient is nonzero). Self-scheduled: the block keeps its rate inside a subsystem.

 InitialStates are the previous inputs u(-1), u(-2), ..., u(-n): a scalar sets all of them.

 #strong[Parameters];

 

#table(
  columns: 3,
  table.header([Parameter], [Default value], [Description], ),
  [#raw("Coefficients");], [\[0.5, 0.5\]], [Filter coefficients h0, h1, ... in ascending powers of z^-1.], 
  [#raw("InitialStates");], [0], [The previous inputs u(-1), ..., u(-n): a scalar or n values.], 
  [#raw("SampleTime");], [-1], [Sample time in seconds: -1 inherits the model step, inf is a constant sample time (sampled once), a text is evaluated on the model variables.], 
)
 #strong[Algorithms];

 

- INIT loads the previous inputs; empty Coefficients or an InitialStates of another length than 1 or n is an error.
- ALGEBRAIC computes the sum at a sample hit and holds it in between; UPDATE shifts the input history. #strong[Equation or Rule];

 #latex("y(k) = \\sum_{i=0}^{n} h_i \\, u(k-i)"); #strong[Extended Capabilities];

 Code generation: supported for C and Rust.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/discrete/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/discrete/DiscreteTransferFcn.cpp", title: "Runtime")


== See also

#nlink(<nflow_blocks:discrete.DiscreteFilter>)[DiscreteFilter];, #nlink(<nflow_blocks:discrete.DiscreteTransferFcn>)[DiscreteTransferFcn];, #nlink(<nflow_blocks:discrete.Delay>)[Delay];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
