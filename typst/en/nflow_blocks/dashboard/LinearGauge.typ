#import "../nelson_help.typ": *

= LinearGauge <nflow_blocks:dashboard.LinearGauge>


#block-icon(image("LinearGauge.svg"))

Displays a bound signal on a straight linear scale.

== Syntax

- #raw("Block type: LinearGauge");

== Description

Displays a bound signal on a straight linear scale.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Dashboard blocks], 
  [Type], [#raw("LinearGauge");], 
  [Label], [Linear Gauge], 
)
  #strong[Description];

 The Linear Gauge block shows the value of the bound signal as a marker moving along a straight linear scale between the configured limits.

 #strong[Ports];

 #strong[Input(s)];

 This block declares no input ports.

 #strong[Output(s)];

 This block declares no output ports.

 #strong[Parameters];

 

#table(
  columns: 2,
  table.header([Parameter], [Default value], ),
  [#raw("LabelPosition");], [Top], 
  [#raw("Binding");], [], 
  [#raw("ShowInitialText");], [on], 
  [#raw("ScaleColors");], [\[\]], 
  [#raw("Limits");], [\[0, -1, 100\]], 
  [#raw("FontColor");], [\[0, 0, 0\]], 
  [#raw("Opacity");], [1], 
  [#raw("ScaleDirection");], [Clockwise], 
)
 #strong[Inspector Keys];

 These serialized keys are exposed by the block inspector.

 

- #raw("LabelPosition");
- #raw("Binding");
- #raw("ShowInitialText");
- #raw("ScaleColors");
- #raw("Limits");
- #raw("FontColor");
- #raw("Opacity");
- #raw("ScaleDirection"); #strong[Block Characteristics];

 

#table(
  columns: 2,
  [Block type], [LinearGauge], 
  [Family], [Dashboard blocks], 
  [Rendered size], [210 x 90], 
  [Phases], [INIT, AFTER\_STEP], 
  [Direct feedthrough], [see Algorithms], 
  [Internal state or history], [yes], 
  [Signal data type], [double numeric values], 
)
 #strong[Algorithms];

 

- INIT resets the widget to its initial reading.
- AFTER\_STEP samples the bound signal and refreshes the display.
- The block visualizes the signal only; it declares no input or output signal ports. #strong[Extended Capabilities];

 This page describes the native runtime behavior observed in the module C++ sources. Declared phases indicate when the simulation engine calls the block.

 Code generation: supported for C and Rust.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/dashboard/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/DashboardHandlers.cpp", title: "Runtime")


== See also

#nlink(<nflow_blocks:dashboard.MultiStateImage>)[MultiStateImage];, #nlink(<nflow_blocks:dashboard.PushButton>)[PushButton];, #nlink(<nflow_blocks:dashboard.QuarterGauge>)[QuarterGauge];, #nlink(<nflow_blocks:dashboard.RadioButton>)[RadioButton];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Author: Allan CORNET
