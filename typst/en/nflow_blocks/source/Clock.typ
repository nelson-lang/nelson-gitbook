#import "../nelson_help.typ": *

= Clock <nflow_blocks:source.Clock>


#block-icon(image("Clock.svg"))

Outputs the current simulation time.

== Syntax

- #raw("Block type: Clock");

== Output argument

/ output ports: 1 output port(s) declared.

== Description

Outputs the current simulation time.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Source blocks], 
  [Type], [#raw("Clock");], 
  [Label], [Clock], 
)
  #strong[Description];

 Outputs the current simulation time in seconds.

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
  [#raw("DisplayTime");], [false], 
  [#raw("Decimation");], [10], 
)
 #strong[Inspector Keys];

 These serialized keys are exposed by the block inspector.

 

- #raw("DisplayTime");
- #raw("Decimation"); #strong[Block Characteristics];

 

#table(
  columns: 2,
  [Block type], [Clock], 
  [Family], [Source blocks], 
  [Rendered size], [80 x 80], 
  [Phases], [OUTPUT], 
  [Direct feedthrough], [see Algorithms], 
  [Internal state or history], [not observed in the documented runtime], 
  [Signal data type], [double numeric values], 
)
 #strong[Algorithms];

 

- OUTPUT block with no inputs.
- Writes ctx.t directly to the output.
- DisplayTime and Decimation affect icon display only. #strong[Equation or Rule];

 #latex("y = t"); #strong[Extended Capabilities];

 This page describes the native runtime behavior observed in the module C++ sources. Declared phases indicate when the simulation engine calls the block.

 Code generation: supported for C and Rust.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/source/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/source/Clock.cpp", title: "Runtime")


== See also

#nlink(<nflow_blocks:source.Ramp>)[Ramp];, #nlink(<nflow_blocks:source.Sin>)[Sin];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Author: Allan CORNET
