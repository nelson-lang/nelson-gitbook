#import "../nelson_help.typ": *

= stringCompare <nflow_blocks:string.stringCompare>


#block-icon(image("stringCompare.svg"))

Compares two string signals.

== Syntax

- #raw("Block type: stringCompare");

== Input argument

/ input ports: 2 input port(s) declared.

== Output argument

/ output ports: 1 output port(s) declared.

== Description

Compares two string signals.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [String blocks], 
  [Type], [#raw("stringCompare");], 
  [Label], [String Compare], 
)
  #strong[Description];

 Outputs true (1) when the two input strings are equal, otherwise false (0). CaseSensitive set to false ignores the letter case; NumCharacters greater than 0 compares only the first NumCharacters characters.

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
  [Port\_1], [Boolean result of the comparison.], [right], [x\=100, y\=40], 
)
 #strong[Parameters];

 

#table(
  columns: 3,
  table.header([Parameter], [Default value], [Meaning], ),
  [#raw("CaseSensitive");], [true], [When true (default), letter case matters.], 
  [#raw("NumCharacters");], [0], [0 compares the whole strings; N greater than 0 compares the first N characters.], 
)
 #strong[Inspector Keys];

 These serialized keys are exposed by the block inspector.

 

- #raw("CaseSensitive");
- #raw("NumCharacters"); #strong[Block Characteristics];

 

#table(
  columns: 2,
  [Block type], [stringCompare], 
  [Family], [String blocks], 
  [Rendered size], [100 x 80], 
  [Phases], [INIT, ALGEBRAIC], 
  [Direct feedthrough], [yes], 
  [Internal state or history], [none], 
  [Signal data type], [string inputs, boolean output], 
)
 #strong[Algorithms];

 

- Algebraic block with direct feedthrough.
- A connected input that is not a string signal stops the run with a diagnostic. #strong[Equation or Rule];

 #latex("y = (u_1 = u_2)"); #strong[Extended Capabilities];

 String signals carry text between blocks. They are accepted by the string blocks, the FMU block (String and Binary variables), label and subsystem ports, display, ToWorkspace (a string array) and terminator; any other block rejects them at compile time.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/string/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/string/stringBlocks.cpp", title: "Runtime")


== See also

#nlink(<nflow_blocks:string.stringConstant>)[stringConstant];, #nlink(<nflow_blocks:string.stringConcatenate>)[stringConcatenate];, #nlink(<nflow_blocks:string.stringLength>)[stringLength];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Author: Allan CORNET
