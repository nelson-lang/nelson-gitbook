#import "../nelson_help.typ": *

= Polar2Cart <nflow_blocks:math.Polar2Cart>


#block-icon(image("Polar2Cart.svg"))

Converts polar coordinates to Cartesian coordinates.

== Syntax

- #raw("Block type: Polar2Cart");

== Input argument

/ r: Radius.
/ theta: Angle in radians.

== Output argument

/ x: x \= r cos(theta).
/ y: y \= r sin(theta).

== Description

Converts polar coordinates to Cartesian coordinates.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Math blocks], 
  [Type], [#raw("Polar2Cart");], 
  [Label], [Polar to Cartesian], 
)
  #strong[Description];

 Element-wise conversion; a scalar input is broadcast to the width of the other one. No parameter, no state.

 #strong[Parameters];

 This block has no parameter.

 #strong[Algorithms];

 

- x \= r cos(theta), y \= r sin(theta), element by element. #strong[Equation or Rule];

 #latex("x = r\\cos\\theta, \\quad y = r\\sin\\theta"); #strong[Extended Capabilities];

 Code generation: supported for C and Rust.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/math/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/math/Polar2Cart.cpp", title: "Runtime")


== See also

#nlink(<nflow_blocks:math.Cart2Polar>)[Cart2Polar];, #nlink(<nflow_blocks:math.Trigonometry>)[Trigonometry];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
