#import "../nelson_help.typ": *

= ManualSwitch <nflow_blocks:utility.ManualSwitch>


#block-icon(image("ManualSwitch.svg"))

Outputs one of two configured values from state.

== Syntax

- #raw("Block type: ManualSwitch");

== Output argument

/ output ports: 1 output port(s) declared.

== Description

Outputs one of two configured values from state.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Utility blocks], 
  [Type], [#raw("ManualSwitch");], 
  [Label], [Toggle Switch], 
)
  #strong[Description];

 Two-state toggle source. The block has no inputs and a single output that

 #strong[Ports];

 #strong[Input(s)];

 This block declares no input ports.

 #strong[Output(s)];

 

#table(
  columns: 4,
  table.header([Port], [Role], [Side], [Position], ),
  [Port\_1], [Numeric signal produced by the block.], [right], [x\=80, y\=25], 
)
 #strong[Parameters];

 

#table(
  columns: 2,
  table.header([Parameter], [Default value], ),
  [#raw("State");], [0], 
  [#raw("OnLabel");], [ON], 
  [#raw("OffLabel");], [OFF], 
  [#raw("OnValue");], [1], 
  [#raw("OffValue");], [0], 
)
 #strong[Inspector Keys];

 These serialized keys are exposed by the block inspector.

 

- #raw("State");
- #raw("OnLabel");
- #raw("OffLabel");
- #raw("OnValue");
- #raw("OffValue"); #strong[Block Characteristics];

 

#table(
  columns: 2,
  [Block type], [ManualSwitch], 
  [Family], [Utility blocks], 
  [Rendered size], [80 x 50], 
  [Phases], [OUTPUT], 
  [Direct feedthrough], [see Algorithms], 
  [Internal state or history], [yes], 
  [Signal data type], [double numeric values], 
)
 #strong[Algorithms];

 

- OUTPUT block with no inputs.
- Nonzero State outputs OnValue; zero State outputs OffValue.
- OnLabel and OffLabel affect UI labels only. #strong[Equation or Rule];

 #latex("y = \\begin{cases} OnValue, & State \\ne 0 \\\\ OffValue, & State = 0 \\end{cases}"); #strong[Extended Capabilities];

 This page describes the native runtime behavior observed in the module C++ sources. Declared phases indicate when the simulation engine calls the block.

 Code generation: supported for C and Rust.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/utility/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/source/ManualSwitch.cpp", title: "Runtime")


== See also

#nlink(<nflow_blocks:utility.Switch>)[Switch];, #nlink(<nflow_blocks:source.Constant>)[Constant];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Author: Allan CORNET
