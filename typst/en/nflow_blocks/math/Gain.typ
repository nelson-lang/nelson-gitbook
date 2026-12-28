#import "../nelson_help.typ": *

= Gain <nflow_blocks:math.Gain>


#block-icon(image("Gain.svg"))

Multiplies the input by a scalar or vector gain, element by element.

== Syntax

- #raw("Block type: Gain");

== Input argument

/ input ports: 1 input port(s) declared.

== Output argument

/ output ports: 1 output port(s) declared.

== Description

Multiplies the input by a scalar or vector gain, element by element.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Math blocks], 
  [Type], [#raw("Gain");], 
  [Label], [Gain], 
)
  #strong[Description];

 Multiplies the input by a constant gain, element by element: #raw("y = K.*u");, the default element-wise multiplication of the de facto standard.

 The gain is a scalar or a vector: a number, a list such as #raw("[1 -1]");, an expression text such as #raw("\"[1 -1]\""); or #raw("\"2*K\"");, or a variable holding an array. Scalar expansion applies on either side:

 

- a scalar gain scales every element of the input; the output has the shape of the input;
- a vector gain applied to a scalar input gives a vector output with one element per gain element (#raw("u = 2");, #raw("K = [1 -1]"); gives #raw("[2 -2]"););
- a vector gain and a vector input of the same width are multiplied element by element (#raw("u = [2 3]");, #raw("K = [1 -1]"); gives #raw("[2 -3]");). Any other combination is an error reported before the simulation starts, naming the block and both sizes: a vector gain whose length differs from the input width (#raw("u = [2 3]");, #raw("K = [1 -1 4]");), a vector gain applied to a matrix input, or a matrix gain.

 #strong[Ports];

 #strong[Input(s)];

 

#table(
  columns: 4,
  table.header([Port], [Role], [Side], [Position], ),
  [Port\_1], [Numeric signal read by the block.], [left], [x\=0, y\=40], 
)
 #strong[Output(s)];

 

#table(
  columns: 4,
  table.header([Port], [Role], [Side], [Position], ),
  [Port\_1], [Numeric signal produced by the block.], [right], [x\=100, y\=40], 
)
 #strong[Parameters];

 

#table(
  columns: 2,
  table.header([Parameter], [Default value], ),
  [#raw("Gain");], [1], 
)
 #strong[Inspector Keys];

 These serialized keys are exposed by the block inspector.

 

- #raw("Gain"); #strong[Block Characteristics];

 

#table(
  columns: 2,
  [Block type], [Gain], 
  [Family], [Math blocks], 
  [Rendered size], [100 x 80], 
  [Phases], [ALGEBRAIC], 
  [Direct feedthrough], [yes], 
  [Internal state or history], [yes], 
  [Signal data type], [double numeric values], 
)
 #strong[Algorithms];

 

- Algebraic block.
- If input 1 is unconnected, the stored output is emitted; otherwise each element of the input is multiplied by the matching element of the gain, a scalar on either side being expanded.
- The output width is the larger of the input width and the gain length; it is fixed before the run. #strong[Equation or Rule];

 #latex("y_i = K_i\\,u_i"); #strong[Extended Capabilities];

 This page describes the native runtime behavior observed in the module C++ sources. Declared phases indicate when the simulation engine calls the block.

 Code generation: supported for C and Rust.

 In generated code a vector gain becomes one scalar multiplication per element. A gain text over an array variable (#raw("\"N\"");, #raw("\"2*N\"");) is read as in the simulation. A width mismatch is refused, as is a gain text that resolves to nothing, with the block and the parameter named.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/math/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/math/Gain.cpp", title: "Runtime")


== See also

#nlink(<nflow_blocks:math.Bias>)[Bias];, #nlink(<nflow_blocks:math.Product>)[Product];, #nlink(<nflow_blocks:math.Sum>)[Sum];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [vector gain: element-wise K.\*u with scalar expansion on either side; a width mismatch or a matrix gain is an error (only the first element was read before)],
)

// Author: Allan CORNET
