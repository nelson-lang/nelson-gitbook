#import "../nelson_help.typ": *

= RateLimiter <nflow_blocks:nonlinear.RateLimiter>


#block-icon(image("RateLimiter.svg"))

Limits rising and falling signal rates.

== Syntax

- #raw("Block type: RateLimiter");

== Input argument

/ input ports: 1 input port(s) declared.

== Output argument

/ output ports: 1 output port(s) declared.

== Description

Limits rising and falling signal rates.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Nonlinear blocks], 
  [Type], [#raw("RateLimiter");], 
  [Label], [Rate Lim.], 
)
  #strong[Description];

 Limits the rate of change (rise\/fall) of the input signal.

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
  [#raw("RisingSlewLimit");], [1], 
  [#raw("FallingSlewLimit");], [1], 
)
 #strong[Inspector Keys];

 These serialized keys are exposed by the block inspector.

 

- #raw("RisingSlewLimit");
- #raw("FallingSlewLimit"); #strong[Block Characteristics];

 

#table(
  columns: 2,
  [Block type], [RateLimiter], 
  [Family], [Nonlinear blocks], 
  [Rendered size], [80 x 80], 
  [Phases], [INIT, OUTPUT, UPDATE], 
  [Direct feedthrough], [see Algorithms], 
  [Internal state or history], [yes], 
  [Signal data type], [double numeric values], 
)
 #strong[Algorithms];

 

- INIT sets the stored output to 0.
- OUTPUT emits the stored value. UPDATE clamps input between previous - FallingSlewLimit\*dt and previous + RisingSlewLimit\*dt.
- RisingSlewLimit and FallingSlewLimit are clamped to nonnegative values. #strong[Equation or Rule];

 #latex("y = \\operatorname{clamp}(u,\\,y_{prev} - FallingSlewLimit\\,dt,\\,y_{prev} + RisingSlewLimit\\,dt)"); #strong[Extended Capabilities];

 This page describes the native runtime behavior observed in the module C++ sources. Declared phases indicate when the simulation engine calls the block.

 Code generation: supported for C and Rust.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/nonlinear/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/nonlinear/RateLimiter.cpp", title: "Runtime")


== See also

#nlink(<nflow_blocks:nonlinear.Saturate>)[Saturate];, #nlink(<nflow_blocks:nonlinear.Quantizer>)[Quantizer];, #nlink(<nflow_blocks:continuous.TransportDelay>)[TransportDelay];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Author: Allan CORNET
