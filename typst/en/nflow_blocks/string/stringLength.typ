#import "../nelson_help.typ": *

= stringLength <nflow_blocks:string.stringLength>


#block-icon(image("stringLength.svg"))

Outputs the length of a string signal.

== Syntax

- #raw("Block type: stringLength");

== Input argument

/ input ports: 1 input port(s) declared.

== Output argument

/ output ports: 1 output port(s) declared.

== Description

Outputs the length of a string signal.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [String blocks], 
  [Type], [#raw("stringLength");], 
  [Label], [String Length], 
)
  #strong[Description];

 Outputs the number of characters of the input string as an int32 signal. The length counts the bytes of the UTF-8 text.

 #strong[Ports];

 #strong[Input(s)];

 

#table(
  columns: 4,
  table.header([Port], [Role], [Side], [Position], ),
  [Port\_1], [String signal.], [left], [x\=0, y\=30], 
)
 #strong[Output(s)];

 

#table(
  columns: 4,
  table.header([Port], [Role], [Side], [Position], ),
  [Port\_1], [int32 length.], [right], [x\=100, y\=30], 
)
 #strong[Block Characteristics];

 

#table(
  columns: 2,
  [Block type], [stringLength], 
  [Family], [String blocks], 
  [Rendered size], [100 x 60], 
  [Phases], [INIT, ALGEBRAIC], 
  [Direct feedthrough], [yes], 
  [Internal state or history], [none], 
  [Signal data type], [string input, int32 output], 
)
 #strong[Algorithms];

 

- Algebraic block with direct feedthrough. #strong[Equation or Rule];

 #latex("y = \\operatorname{length}(u)"); #strong[Extended Capabilities];

 String signals carry text between blocks. They are accepted by the string blocks, the FMU block (String and Binary variables), label and subsystem ports, display, ToWorkspace (a string array) and terminator; any other block rejects them at compile time.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/string/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/string/stringBlocks.cpp", title: "Runtime")


== See also

#nlink(<nflow_blocks:string.stringConstant>)[stringConstant];, #nlink(<nflow_blocks:string.stringCompare>)[stringCompare];, #nlink(<nflow_blocks:string.stringConcatenate>)[stringConcatenate];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Author: Allan CORNET
