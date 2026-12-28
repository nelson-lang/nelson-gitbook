#import "../nelson_help.typ": *

= CompareToZero <nflow_blocks:logic.CompareToZero>


#block-icon(image("CompareToZero.svg"))

Compares one input to zero.

== Syntax

- #raw("Block type: CompareToZero");

== Input argument

/ input ports: 1 input port(s) declared.

== Output argument

/ output ports: 1 output port(s) declared.

== Description

Compares one input to zero.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Logic blocks], 
  [Type], [#raw("CompareToZero");], 
  [Label], [Compare Zero], 
)
  #strong[Description];

 Compares the input signal with zero and outputs 1 when #raw("u relop 0"); is true, otherwise 0.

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
  [#raw("relop");], [\~\=], 
)
 #strong[Inspector Keys];

 These serialized keys are exposed by the block inspector.

 

- #raw("relop"); #strong[Block Characteristics];

 

#table(
  columns: 2,
  [Block type], [CompareToZero], 
  [Family], [Logic blocks], 
  [Rendered size], [100 x 80], 
  [Phases], [ALGEBRAIC], 
  [Direct feedthrough], [yes], 
  [Internal state or history], [not observed in the documented runtime], 
  [Signal data type], [double numeric values], 
)
 #strong[Algorithms];

 

- Algebraic block. Requires the first input port.
- #raw("relop"); is one of #raw("==");, #raw("~=");, #raw("<");, #raw("<=");, #raw(">="); and #raw(">");; #raw("~="); is the inequality.
- Any other value is refused before a simulation, before a code generation and by NFlow.validate, with an error that names the expected value (see block\_names). #strong[Equation or Rule];

 #latex("y = \\begin{cases} 1, & u \\;\\mathrm{relop}\\; 0 \\\\ 0, & \\mathrm{otherwise} \\end{cases} \\qquad \\mathrm{relop} \\in \\{=\\!=,\\; \\neq,\\; <,\\; \\le,\\; \\ge,\\; >\\}"); #strong[Extended Capabilities];

 This page describes the native runtime behavior observed in the module C++ sources. Declared phases indicate when the simulation engine calls the block.

 Code generation: supported for C and Rust.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/logic/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/logic/CompareToZero.cpp", title: "Runtime")


== See also

#nlink(<nflow_blocks:logic.CompareToConstant>)[CompareToConstant];, #nlink(<nflow_blocks:logic.RelationalOperator>)[RelationalOperator];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [parameter values of the de facto standard: \=\=, \~\=, \<, \<\=, \>\=, \>],
)

// Author: Allan CORNET
