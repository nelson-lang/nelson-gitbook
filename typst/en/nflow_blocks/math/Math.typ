#import "../nelson_help.typ": *

= Math <nflow_blocks:math.Math>

Mathematical function of the input.

== Syntax

- #raw("Block type: Math");

== Input argument

/ input ports: 1 input port(s) declared.

== Output argument

/ output ports: 1 output port(s) declared.

== Description

Mathematical function of the input.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Math blocks], 
  [Type], [#raw("Math");], 
  [Label], [Math Function], 
)
 #strong[Description];

 Applies the mathematical function selected by the #raw("Function"); parameter, element-wise, with scalar expansion for vector signals.

 #strong[Function];

 Single-input values: #raw("exp"); (default), #raw("log");, #raw("10^u"); (10 raised to the input), #raw("log10");, #raw("magnitude^2"); (|u|^2), #raw("square"); (u\*u), #raw("conj"); (complex conjugate), #raw("reciprocal"); (1\/u).

 Two-input values (u1 on port 1, u2 on port 2): #raw("pow"); (u1^u2), #raw("hypot"); (sqrt(u1^2+u2^2)), #raw("rem"); (remainder with the sign of u1), #raw("mod"); (modulo with the sign of u2, mod(u1,0)\=u1).

 Only these 12 values are accepted. The trigonometric and hyperbolic functions (#raw("sin");, #raw("cos");, #raw("tan");, #raw("asin");, #raw("acos");, #raw("atan");, #raw("sinh");, #raw("cosh");, #raw("tanh");) are values of the #nlink(<nflow_blocks:math.Trigonometry>)[Trigonometry]; block (same #raw("Function");), the square root is the #nlink(<nflow_blocks:math.Sqrt>)[Sqrt]; block and the sign is the #nlink(<nflow_blocks:math.Signum>)[Signum]; block. A Math block with one of these functions, or with another value, is refused before a simulation, before a code generation and by NFlow.validate, with an error that names the block or the value to use.

 This page describes the native runtime behavior observed in the module C++ sources. Declared phases indicate when the simulation engine calls the block.

 Code generation: supported for C and Rust.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/math/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/math/Math.cpp", title: "Runtime")


== See also

#nlink(<nflow_blocks:math.Trigonometry>)[Trigonometry];, #nlink(<nflow_blocks:math.Sqrt>)[Sqrt];, #nlink(<nflow_blocks:math.Signum>)[Signum];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [replaces the former complex conjugate block (see block\_names): Function "conj"; parameter values of the de facto standard (trigonometric functions in Trigonometry, sqrt in Sqrt, sign in Signum)],
)

// Author: Allan CORNET
