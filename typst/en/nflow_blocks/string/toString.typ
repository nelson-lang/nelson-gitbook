#import "../nelson_help.typ": *

= toString <nflow_blocks:string.toString>


#block-icon(image("toString.svg"))

Converts a number to a string signal.

== Syntax

- #raw("Block type: toString");

== Input argument

/ input ports: 1 input port(s) declared.

== Output argument

/ output ports: 1 output port(s) declared.

== Description

Converts a number to a string signal.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [String blocks], 
  [Type], [#raw("toString");], 
  [Label], [To String], 
)
  #strong[Description];

 Formats its numeric input with the Format parameter and outputs the text as a string signal. A boolean input becomes true or false.

 #strong[Ports];

 #strong[Input(s)];

 

#table(
  columns: 4,
  table.header([Port], [Role], [Side], [Position], ),
  [Port\_1], [Numeric signal.], [left], [x\=0, y\=30], 
)
 #strong[Output(s)];

 

#table(
  columns: 4,
  table.header([Port], [Role], [Side], [Position], ),
  [Port\_1], [String signal.], [right], [x\=100, y\=30], 
)
 #strong[Parameters];

 

#table(
  columns: 3,
  table.header([Parameter], [Default value], [Meaning], ),
  [#raw("Format");], [%g], [Format with exactly one numeric conversion (%d, %i, %u, %x, %X, %o, %f, %e, %g and their upper-case forms, with flags, width and precision). Default %g.], 
)
 #strong[Inspector Keys];

 These serialized keys are exposed by the block inspector.

 

- #raw("Format"); #strong[Block Characteristics];

 

#table(
  columns: 2,
  [Block type], [toString], 
  [Family], [String blocks], 
  [Rendered size], [100 x 60], 
  [Phases], [INIT, ALGEBRAIC], 
  [Direct feedthrough], [yes], 
  [Internal state or history], [none], 
  [Signal data type], [numeric input, string output], 
)
 #strong[Algorithms];

 

- Algebraic block with direct feedthrough.
- An invalid Format stops the run at initialization with a diagnostic.
- Integer conversions round the value to the nearest integer. #strong[Equation or Rule];

 #latex("y = \\operatorname{sprintf}(\\text{Format},\\,u)"); #strong[Extended Capabilities];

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
