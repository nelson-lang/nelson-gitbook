#import "../nelson_help.typ": *

= TappedDelayLine <nflow_blocks:discrete.TappedDelayLine>


#block-icon(image("TappedDelayLine.svg"))

Outputs the last N samples of a scalar signal as a vector.

== Syntax

- #raw("Block type: TappedDelayLine");

== Input argument

/ u: Scalar numeric signal.

== Output argument

/ y: Vector of N delayed samples (N + 1 with includeCurrent).

== Description

Outputs the last N samples of a scalar signal as a vector.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Discrete blocks], 
  [Type], [#raw("TappedDelayLine");], 
  [Label], [Tapped Delay], 
)
  #strong[Description];

 The block samples its scalar input at its own period and outputs the N previous samples as one vector. Between two sample hits the output is held.

 With includeCurrent on, the current sample is added: last with Oldest, first with Newest. The block then reads its input directly; otherwise it breaks an algebraic loop.

 The output ports of the generated code are out\_\<id\>, out\_\<id\>\_p1, ... (one per element).

 #strong[Parameters];

 

#table(
  columns: 3,
  table.header([Parameter], [Default value], [Description], ),
  [#raw("NumDelays");], [4], [Number of delays N: a positive integer (the -1 of the de facto standard, which infers N, is not supported).], 
  [#raw("vinit");], [0], [Value of the samples before the first hit (a finite scalar).], 
  [#raw("DelayOrder");], [Oldest], [Oldest: oldest sample first; Newest: newest sample first.], 
  [#raw("includeCurrent");], [off], [on: adds the current input to the output.], 
  [#raw("samptime");], [-1], [Sample period in seconds; -1 takes the base step.], 
)
 #strong[Algorithms];

 

- At each sample hit k, the history holds u(k-1), ..., u(k-N); the output is built from it (and from u(k) with includeCurrent), then u(k) enters the history.
- A vector input, a NumDelays that is not a positive integer, an unknown DelayOrder or a period that is neither -1 nor positive is an error. #strong[Equation or Rule];

 #latex("y = \\left[u(k-N), \\dots, u(k-1)\\right] \\ \\text{(Oldest)}, \\quad y = \\left[u(k-1), \\dots, u(k-N)\\right] \\ \\text{(Newest)}"); #strong[Extended Capabilities];

 Code generation: supported for C and Rust.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/discrete/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/discrete/TappedDelayLine.cpp", title: "Runtime")


== See also

#nlink(<nflow_blocks:discrete.Delay>)[Delay];, #nlink(<nflow_blocks:discrete.UnitDelay>)[UnitDelay];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
