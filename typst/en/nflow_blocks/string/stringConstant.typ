#import "../nelson_help.typ": *

= stringConstant <nflow_blocks:string.stringConstant>


#block-icon(image("stringConstant.svg"))

Outputs a constant string signal.

== Syntax

- #raw("Block type: stringConstant");

== Output argument

/ output ports: 1 output port(s) declared.

== Description

Outputs a constant string signal.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [String blocks], 
  [Type], [#raw("stringConstant");], 
  [Label], [String Constant], 
)
  #strong[Description];

 Outputs the text of the String parameter as a string signal. A value written between double or single quotes stands for its content.

 #strong[Ports];

 #strong[Output(s)];

 

#table(
  columns: 4,
  table.header([Port], [Role], [Side], [Position], ),
  [Port\_1], [String signal holding the String parameter.], [right], [x\=100, y\=30], 
)
 #strong[Parameters];

 

#table(
  columns: 3,
  table.header([Parameter], [Default value], [Meaning], ),
  [#raw("String");], [Hello], [Text of the output signal.], 
)
 #strong[Inspector Keys];

 These serialized keys are exposed by the block inspector.

 

- #raw("String"); #strong[Block Characteristics];

 

#table(
  columns: 2,
  [Block type], [stringConstant], 
  [Family], [String blocks], 
  [Rendered size], [100 x 60], 
  [Phases], [OUTPUT], 
  [Direct feedthrough], [no], 
  [Internal state or history], [none], 
  [Signal data type], [string], 
)
 #strong[Algorithms];

 

- Source block: the output is set in the OUTPUT phase.
- The empty string is a valid value. #strong[Equation or Rule];

 #latex("y = \\text{String}"); #strong[Extended Capabilities];

 String signals carry text between blocks. They are accepted by the string blocks, the FMU block (String and Binary variables), label and subsystem ports, display, ToWorkspace (a string array) and terminator; any other block rejects them at compile time.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/string/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/string/stringBlocks.cpp", title: "Runtime")


== See also

#nlink(<nflow_blocks:string.stringCompare>)[stringCompare];, #nlink(<nflow_blocks:string.stringConcatenate>)[stringConcatenate];, #nlink(<nflow_blocks:string.stringLength>)[stringLength];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Author: Allan CORNET
