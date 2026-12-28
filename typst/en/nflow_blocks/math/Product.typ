#import "../nelson_help.typ": *

= Product <nflow_blocks:math.Product>


#block-icon(image("Product.svg"))

Multiplies connected inputs.

== Syntax

- #raw("Block type: Product");

== Input argument

/ input ports: The number of input ports is configurable.

== Output argument

/ output ports: 1 output port(s) declared.

== Description

Multiplies connected inputs.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Math blocks], 
  [Type], [#raw("Product");], 
  [Label], [Mult], 
)
  #strong[Description];

 Multiplies or divides connected inputs in element-wise or matrix mode. The Inputs parameter specifies the operation for each port. The spacer #raw("|"); only places the ports on the icon: #raw("\"*|/\""); is the same as #raw("\"*/\"");.

 In matrix mode, a nonscalar divisor must be square and use single or double precision. Convert integer inputs before matrix division.

 With one input in element-wise mode (#raw("Inputs"); #raw("\"*\""); or 1), the block multiplies the elements of that input: the output is a scalar. #raw("Multiplication"); #raw("\"Matrix(*)\""); with #raw("Inputs"); #raw("\"**\""); gives the matrix product of two inputs; #raw("\"*/\""); divides input 1 by input 2.

 A singular matrix divisor stops simulation with a diagnostic. Generated C and Rust models signal a singular divisor with NaN output values; their step function has no error return.

 #strong[Ports];

 Input ports are arranged according to the configured operations.

 #strong[Output(s)];

 One output carries the result.

 #strong[Parameters];

 Inputs selects multiplication or division for each port. Multiplication selects element-wise or matrix operations.

 #strong[Block Characteristics];

 

#table(
  columns: 2,
  [Block type], [Product], 
  [Family], [Math blocks], 
  [Rendered size], [Depends on the configuration and can be resized.], 
  [Phases], [ALGEBRAIC], 
  [Direct feedthrough], [yes], 
  [Internal state or history], [not observed in the documented runtime], 
  [Signal data type], [Numeric signals; supported types depend on the operation.], 
)
 #strong[Algorithms];

 

- Algebraic block.
- Applies the configured multiplication or division to each connected input in order; unconnected ports are skipped. #strong[Equation or Rule];

 Each input is multiplied or divided into the result in port order.

 #strong[Extended Capabilities];

 This page describes the native runtime behavior observed in the module C++ sources. Declared phases indicate when the simulation engine calls the block.

 Code generation: supported for C and Rust.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/math/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/math/Product.cpp", title: "Runtime")


== See also

#nlink(<nflow_blocks:math.Sum>)[Sum];, #nlink(<nflow_blocks:math.Gain>)[Gain];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [replaces the former division, element product and matrix product blocks (see block\_names): Inputs "\*\/", one input with Inputs "\*", Multiplication "Matrix(\*)"],
)

// Author: Allan CORNET
