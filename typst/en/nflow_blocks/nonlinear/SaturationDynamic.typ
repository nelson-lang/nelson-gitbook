#import "../nelson_help.typ": *

= SaturationDynamic <nflow_blocks:nonlinear.SaturationDynamic>


#block-icon(image("SaturationDynamic.svg"))

Bounds a signal to limits given by two input signals.

== Syntax

- #raw("Block type: SaturationDynamic");

== Input argument

/ up: Upper limit (signal), broadcast when scalar.
/ u: Numeric signal u (scalar or vector).
/ lo: Lower limit (signal), broadcast when scalar.

== Output argument

/ y: Bounded signal, with the shape of the widest input.

== Description

Bounds a signal to limits given by two input signals.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Nonlinear blocks], 
  [Type], [#raw("SaturationDynamic");], 
  [Label], [Saturation Dynamic], 
)
  #strong[Description];

 The output is the input u bounded by the signals up and lo. The input ports follow the order up, u, lo of the de facto standard block.

 The block has no parameter and no state; its output depends directly on its three inputs.

 #strong[Parameters];

 This block has no parameter.

 #strong[Algorithms];

 

- y \= up when u \> up, y \= lo when u \< lo, y \= u otherwise (up is tested first when lo \> up), element by element. #strong[Equation or Rule];

 #latex("y = \\begin{cases} up & u > up \\\\ lo & u < lo \\\\ u & \\text{otherwise} \\end{cases}"); #strong[Extended Capabilities];

 Code generation: supported for C and Rust.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/nonlinear/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/nonlinear/SaturationDynamic.cpp", title: "Runtime")


== See also

#nlink(<nflow_blocks:nonlinear.Saturate>)[Saturate];, #nlink(<nflow_blocks:nonlinear.DeadZoneDynamic>)[DeadZoneDynamic];, #nlink(<nflow_blocks:nonlinear.RateLimiterDynamic>)[RateLimiterDynamic];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
