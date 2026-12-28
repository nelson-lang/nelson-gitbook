#import "../nelson_help.typ": *

= Cart2Polar <nflow_blocks:math.Cart2Polar>


#block-icon(image("Cart2Polar.svg"))

Converts Cartesian coordinates to polar coordinates.

== Syntax

- #raw("Block type: Cart2Polar");

== Input argument

/ x: x coordinate.
/ y: y coordinate.

== Output argument

/ r: Radius sqrt(x^2 + y^2).
/ theta: Angle atan2(y, x) in radians, in \[-pi, pi\].

== Description

Converts Cartesian coordinates to polar coordinates.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Math blocks], 
  [Type], [#raw("Cart2Polar");], 
  [Label], [Cartesian to Polar], 
)
  #strong[Description];

 Element-wise conversion; a scalar input is broadcast to the width of the other one. No parameter, no state.

 #strong[Parameters];

 This block has no parameter.

 #strong[Algorithms];

 

- r \= sqrt(x^2 + y^2), theta \= atan2(y, x), element by element. #strong[Equation or Rule];

 #latex("r = \\sqrt{x^2 + y^2}, \\quad \\theta = \\operatorname{atan2}(y, x)"); #strong[Extended Capabilities];

 Code generation: supported for C and Rust.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/math/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/math/Cart2Polar.cpp", title: "Runtime")


== See also

#nlink(<nflow_blocks:math.Polar2Cart>)[Polar2Cart];, #nlink(<nflow_blocks:math.Trigonometry>)[Trigonometry];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
