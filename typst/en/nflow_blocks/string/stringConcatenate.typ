#import "../nelson_help.typ": *

= stringConcatenate <nflow_blocks:string.stringConcatenate>


#block-icon(image("stringConcatenate.svg"))

Concatenates string signals.

== Syntax

- #raw("Block type: stringConcatenate");

== Input argument

/ input ports: 2 input port(s) declared.

== Output argument

/ output ports: 1 output port(s) declared.

== Description

Concatenates string signals.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [String blocks], 
  [Type], [#raw("stringConcatenate");], 
  [Label], [String Concatenate], 
)
  #strong[Description];

 Outputs the concatenation of its input strings, in port order. The Inputs parameter sets the number of input ports.

 #strong[Ports];

 #strong[Input(s)];

 

#table(
  columns: 4,
  table.header([Port], [Role], [Side], [Position], ),
  [Port\_1], [First string signal.], [left], [x\=0, y\=27], 
  [Port\_2], [Second string signal.], [left], [x\=0, y\=53], 
)
 #strong[Output(s)];

 

#table(
  columns: 4,
  table.header([Port], [Role], [Side], [Position], ),
  [Port\_1], [Concatenated string signal.], [right], [x\=100, y\=40], 
)
 #strong[Parameters];

 

#table(
  columns: 3,
  table.header([Parameter], [Default value], [Meaning], ),
  [#raw("Inputs");], [2], [Number of input ports (default 2).], 
)
 #strong[Inspector Keys];

 These serialized keys are exposed by the block inspector.

 

- #raw("Inputs"); #strong[Block Characteristics];

 

#table(
  columns: 2,
  [Block type], [stringConcatenate], 
  [Family], [String blocks], 
  [Rendered size], [100 x 80], 
  [Phases], [INIT, ALGEBRAIC], 
  [Direct feedthrough], [yes], 
  [Internal state or history], [none], 
  [Signal data type], [string], 
)
 #strong[Algorithms];

 

- Algebraic block with direct feedthrough.
- An unconnected input contributes the empty string. #strong[Equation or Rule];

 #latex("y = u_1 \\Vert u_2 \\Vert \\dots \\Vert u_n"); #strong[Extended Capabilities];

 String signals carry text between blocks. They are accepted by the string blocks, the FMU block (String and Binary variables), label and subsystem ports, display, ToWorkspace (a string array) and terminator; any other block rejects them at compile time.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/string/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/string/stringBlocks.cpp", title: "Runtime")


== See also

#nlink(<nflow_blocks:string.stringConstant>)[stringConstant];, #nlink(<nflow_blocks:string.stringCompare>)[stringCompare];, #nlink(<nflow_blocks:string.stringLength>)[stringLength];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Author: Allan CORNET
