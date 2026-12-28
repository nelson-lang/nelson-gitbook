#import "../nelson_help.typ": *

= DiscreteTransferFcn <nflow_blocks:discrete.DiscreteTransferFcn>


#block-icon(image("DiscreteTransferFcn.svg"))

Implements a discrete transfer function.

== Syntax

- #raw("Block type: DiscreteTransferFcn");

== Input argument

/ input ports: 1 input port(s) declared.

== Output argument

/ output ports: 1 output port(s) declared.

== Description

Implements a discrete transfer function.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Discrete blocks], 
  [Type], [#raw("DiscreteTransferFcn");], 
  [Label], [Discrete TF], 
)
  #strong[Description];

 Discrete-time transfer function block (z-domain) defined by numerator and denominator polynomials and a sample time.

 #strong[Ports];

 #strong[Input(s)];

 

#table(
  columns: 4,
  table.header([Port], [Role], [Side], [Position], ),
  [Port\_1], [Numeric signal read by the block.], [left], [x\=0, y\=40], 
)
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
  [#raw("Numerator");], [\[1\]], 
  [#raw("Denominator");], [\[1 -0.5\]], 
  [#raw("SampleTime");], [0.1], 
)
 #strong[Inspector Keys];

 These serialized keys are exposed by the block inspector.

 

- #raw("Numerator");
- #raw("Denominator");
- #raw("SampleTime"); #strong[Block Characteristics];

 

#table(
  columns: 2,
  [Block type], [DiscreteTransferFcn], 
  [Family], [Discrete blocks], 
  [Rendered size], [80 x 80], 
  [Phases], [INIT, OUTPUT, UPDATE], 
  [Direct feedthrough], [see Algorithms], 
  [Internal state or history], [yes], 
  [Signal data type], [double numeric values], 
)
 #strong[Algorithms];

 

- INIT normalizes numerator and denominator by the leading coefficient of Denominator and clears histories.
- OUTPUT emits the stored output. UPDATE samples at SampleTime, shifts histories, and evaluates the recurrence.
- Empty numerator defaults to \[0\], empty denominator to \[1\]. SampleTime : -1 (inherited) and 0 (continuous) sample at the base step, inf (constant) samples once then holds; there is no lower bound. #strong[Equation or Rule];

 discrete transfer-function recurrence

 #strong[Extended Capabilities];

 This page describes the native runtime behavior observed in the module C++ sources. Declared phases indicate when the simulation engine calls the block.

 Code generation: supported for C and Rust.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/discrete/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/discrete/DiscreteTransferFcn.cpp", title: "Runtime")


== See also

#nlink(<nflow_blocks:discrete.DiscreteStateSpace>)[DiscreteStateSpace];, #nlink(<nflow_blocks:continuous.TransferFcn>)[TransferFcn];, #nlink(<nflow_blocks:discrete.UnitDelay>)[UnitDelay];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Author: Allan CORNET
