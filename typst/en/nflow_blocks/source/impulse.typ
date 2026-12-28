#import "../nelson_help.typ": *

= impulse <nflow_blocks:source.impulse>


#block-icon(image("impulse.svg"))

Outputs an impulse at a configured time.

== Syntax

- #raw("Block type: impulse");

== Output argument

/ output ports: 1 output port(s) declared.

== Description

Outputs an impulse at a configured time.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Source blocks], 
  [Type], [#raw("impulse");], 
  [Label], [Impulse], 
)
  #strong[Description];

 Generates an impulse (approximate Dirac) at a given time with specified amplitude.

 #strong[Ports];

 #strong[Input(s)];

 This block declares no input ports.

 #strong[Output(s)];

 

#table(
  columns: 4,
  table.header([Port], [Role], [Side], [Position], ),
  [Port\_1], [Numeric signal produced by the block.], [right], [x\=80, y\=40], 
)
 #strong[Parameters];

 

#table(
  columns: 2,
  table.header([Parameter], [Default value], ),
  [#raw("Time");], [0], 
  [#raw("Amplitude");], [1], 
)
 #strong[Inspector Keys];

 These serialized keys are exposed by the block inspector.

 

- #raw("Time");
- #raw("Amplitude"); #strong[Block Characteristics];

 

#table(
  columns: 2,
  [Block type], [impulse], 
  [Family], [Source blocks], 
  [Rendered size], [80 x 80], 
  [Phases], [OUTPUT], 
  [Direct feedthrough], [see Algorithms], 
  [Internal state or history], [not observed in the documented runtime], 
  [Signal data type], [double numeric values], 
)
 #strong[Algorithms];

 

- OUTPUT block with no inputs.
- The output is Amplitude when abs(t - Time) \<\= dt \/ 2, otherwise 0. #strong[Equation or Rule];

 #latex("y = \\begin{cases} Amplitude, & t \\approx Time \\\\ 0, & \\mathrm{otherwise} \\end{cases}"); #strong[Extended Capabilities];

 This page describes the native runtime behavior observed in the module C++ sources. Declared phases indicate when the simulation engine calls the block.

 Code generation: supported for C and Rust.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/source/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/source/impulse.cpp", title: "Runtime")


== See also

#nlink(<nflow_blocks:source.Step>)[Step];, #nlink(<nflow_blocks:source.Constant>)[Constant];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Author: Allan CORNET
