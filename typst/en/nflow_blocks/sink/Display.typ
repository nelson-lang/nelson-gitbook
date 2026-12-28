#import "../nelson_help.typ": *

= Display <nflow_blocks:sink.Display>


#block-icon(image("Display.svg"))

Stores the latest input value for display.

== Syntax

- #raw("Block type: Display");

== Input argument

/ input ports: 1 input port(s) declared.

== Description

Stores the latest input value for display.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Sink blocks], 
  [Type], [#raw("Display");], 
  [Label], [Display], 
)
  #strong[Description];

 The Display block shows a single scalar value during simulation. It's intended for quick inspection of signals (numeric outputs) in the diagram.

 A string signal is shown as its text.

 #strong[Ports];

 #strong[Input(s)];

 

#table(
  columns: 4,
  table.header([Port], [Role], [Side], [Position], ),
  [Port\_1], [Numeric signal read by the block.], [left], [x\=0, y\=30], 
)
 #strong[Output(s)];

 This block declares no output ports.

 #strong[Parameters];

 

#table(
  columns: 2,
  table.header([Parameter], [Default value], ),
  [#raw("Label");], [Display], 
  [#raw("Format");], [short], 
  [#raw("Decimation");], [1], 
  [#raw("Floating");], [false], 
)
 #strong[Inspector Keys];

 These serialized keys are exposed by the block inspector.

 

- #raw("Label");
- #raw("Format");
- #raw("Decimation");
- #raw("Floating"); #strong[Block Characteristics];

 

#table(
  columns: 2,
  [Block type], [Display], 
  [Family], [Sink blocks], 
  [Rendered size], [120 x 60], 
  [Phases], [INIT, AFTER\_STEP], 
  [Direct feedthrough], [see Algorithms], 
  [Internal state or history], [yes], 
  [Signal data type], [double numeric values], 
)
 #strong[Algorithms];

 

- INIT clears the stored scalar.
- AFTER\_STEP samples input 1 according to Decimation; values below 1 behave as 1.
- The block has no output ports. #strong[Extended Capabilities];

 This page describes the native runtime behavior observed in the module C++ sources. Declared phases indicate when the simulation engine calls the block.

 Code generation: supported for C and Rust.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/sink/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/sink/Display.cpp", title: "Runtime")


== See also

#nlink(<nflow_blocks:sink.Scope>)[Scope];, #nlink(<nflow_blocks:sink.Terminator>)[Terminator];, #nlink(<nflow_blocks:sink.ToFile>)[ToFile];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Author: Allan CORNET
