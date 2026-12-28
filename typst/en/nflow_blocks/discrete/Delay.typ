#import "../nelson_help.typ": *

= Delay <nflow_blocks:discrete.Delay>


#block-icon(image("Delay.svg"))

Delays a sampled signal by an integer number of samples.

== Syntax

- #raw("Block type: Delay");

== Input argument

/ u: Numeric signal u (scalar or vector).
/ d: Delay length, when DelayLengthSource is Input port (rounded, at least 1, clipped to DelayLengthUpperLimit).
/ enable: Enable line, when ShowEnablePort is on: the block runs while it is positive.
/ reset: External reset line, when ExternalReset is not None.
/ x0: Initial condition, when InitialConditionSource is Input port (read at the first sample hit).

== Output argument

/ y: The input delayed by the delay length.

== Description

Delays a sampled signal by an integer number of samples.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Discrete blocks], 
  [Type], [#raw("Delay");], 
  [Label], [Discrete Delay], 
)
  #strong[Description];

 The block outputs its input delayed by DelayLength samples of SampleTime. During the first DelayLength samples the output is InitialCondition.

 The input ports follow the order u, d, enable, reset, x0; only the ports the parameters ask for are shown.

 Without any port beyond u the block answers from its buffer and breaks an algebraic loop. A length, enable, reset or initial-condition port makes the block read its current inputs (direct feedthrough on those ports).

 #strong[Parameters];

 

#table(
  columns: 3,
  table.header([Parameter], [Default value], [Description], ),
  [#raw("DelayLength");], [1], [Delay length in samples (at least 1).], 
  [#raw("DelayLengthSource");], [Dialog], [Dialog: DelayLength; Input port: the d input.], 
  [#raw("DelayLengthUpperLimit");], [100], [Largest delay read from the d input (the buffer size).], 
  [#raw("InitialCondition");], [0], [Output of the first samples and value restored by a reset: a scalar, or one value per element.], 
  [#raw("InitialConditionSource");], [Dialog], [Dialog: InitialCondition; Input port: the x0 input.], 
  [#raw("ExternalReset");], [None], [None, Rising, Falling, Either (edges of the reset line), Level (while nonzero and on the return to zero) or Level hold (while nonzero).], 
  [#raw("ShowEnablePort");], [off], [on: adds the enable input; while it is not positive the block holds its output and its buffer.], 
  [#raw("SampleTime");], [0.1], [Sample period in seconds; -1 and 0 take the base step, inf samples once.], 
)
 #strong[Algorithms];

 

- INIT fills the buffer with InitialCondition; an InitialCondition whose length is neither 1 nor the signal width is an error, and so is an unknown parameter value.
- At each sample hit: a reset refills the buffer with the initial condition and outputs it; otherwise the output is the value stored d samples ago; then the input enters the buffer.
- A length read from the d input is rounded to the nearest integer and clipped to DelayLengthUpperLimit; a length below 1 stops the simulation with an error. #strong[Equation or Rule];

 #latex("y_k = u_{k-D}, \\quad y_k = InitialCondition \\text{ for } k < D"); #strong[Extended Capabilities];

 Code generation: supported for C and Rust.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/discrete/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/discrete/Delay.cpp", title: "Runtime")


== See also

#nlink(<nflow_blocks:discrete.UnitDelay>)[UnitDelay];, #nlink(<nflow_blocks:discrete.Memory>)[Memory];, #nlink(<nflow_blocks:continuous.TransportDelay>)[TransportDelay];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [InitialCondition, DelayLengthSource, InitialConditionSource, ExternalReset and ShowEnablePort parameters],
)

// Author: Allan CORNET
