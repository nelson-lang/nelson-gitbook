#import "../nelson_help.typ": *

= DeadZoneDynamic <nflow_blocks:nonlinear.DeadZoneDynamic>


#block-icon(image("DeadZoneDynamic.svg"))

Zero output inside a zone given by two input signals.

== Syntax

- #raw("Block type: DeadZoneDynamic");

== Input argument

/ up: Upper limit (signal), broadcast when scalar.
/ u: Numeric signal u (scalar or vector).
/ lo: Lower limit (signal), broadcast when scalar.

== Output argument

/ y: Output, with the shape of the widest input.

== Description

Zero output inside a zone given by two input signals.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Nonlinear blocks], 
  [Type], [#raw("DeadZoneDynamic");], 
  [Label], [Dead Zone Dynamic], 
)
  #strong[Description];

 The output is zero while u lies in \[lo, up\]; outside, it is the distance from u to the nearest bound. The input ports follow the order up, u, lo of the de facto standard block.

 The block has no parameter and no state; its output depends directly on its three inputs.

 #strong[Parameters];

 This block has no parameter.

 #strong[Algorithms];

 

- y \= u - up when u \> up, y \= u - lo when u \< lo, y \= 0 otherwise, element by element. #strong[Equation or Rule];

 #latex("y = \\begin{cases} u - up & u > up \\\\ u - lo & u < lo \\\\ 0 & \\text{otherwise} \\end{cases}"); #strong[Extended Capabilities];

 Code generation: supported for C and Rust.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/nonlinear/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/nonlinear/DeadZoneDynamic.cpp", title: "Runtime")


== See also

#nlink(<nflow_blocks:nonlinear.DeadZone>)[DeadZone];, #nlink(<nflow_blocks:nonlinear.SaturationDynamic>)[SaturationDynamic];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
