#import "../nelson_help.typ": *

= stringToDouble <nflow_blocks:string.stringToDouble>


#block-icon(image("stringToDouble.svg"))

Converts a string signal to a double.

== Syntax

- #raw("Block type: stringToDouble");

== Input argument

/ input ports: 1 input port(s) declared.

== Output argument

/ output ports: 1 output port(s) declared.

== Description

Converts a string signal to a double.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [String blocks], 
  [Type], [#raw("stringToDouble");], 
  [Label], [String to Double], 
)
  #strong[Description];

 Parses the input text as a decimal number and outputs it as a double. Leading and trailing spaces are ignored; Inf, -Inf and NaN are recognized. A text that is not a number gives NaN.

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
  [Port\_1], [Double value.], [right], [x\=100, y\=30], 
)
 #strong[Block Characteristics];

 

#table(
  columns: 2,
  [Block type], [stringToDouble], 
  [Family], [String blocks], 
  [Rendered size], [100 x 60], 
  [Phases], [INIT, ALGEBRAIC], 
  [Direct feedthrough], [yes], 
  [Internal state or history], [none], 
  [Signal data type], [string input, double output], 
)
 #strong[Algorithms];

 

- Algebraic block with direct feedthrough. #strong[Equation or Rule];

 #latex("y = \\operatorname{str2double}(u)"); #strong[Extended Capabilities];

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
