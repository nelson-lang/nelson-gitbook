#import "../nelson_help.typ": *

= RateLimiterDynamic <nflow_blocks:nonlinear.RateLimiterDynamic>


#block-icon(image("RateLimiterDynamic.svg"))

Limits the rising and falling rates of a signal to slopes given by two input signals.

== Syntax

- #raw("Block type: RateLimiterDynamic");

== Input argument

/ up: Rising rate limit in units per second (signal), broadcast when scalar.
/ u: Numeric signal u (scalar or vector).
/ lo: Falling rate limit in units per second (signal, usually negative), broadcast when scalar.

== Output argument

/ y: Rate-limited signal.

== Description

Limits the rising and falling rates of a signal to slopes given by two input signals.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Nonlinear blocks], 
  [Type], [#raw("RateLimiterDynamic");], 
  [Label], [Rate Limiter Dynamic], 
)
  #strong[Description];

 The block bounds the change of its output over one step of the run: it rises by at most up\*dt and falls by at most -lo\*dt, dt being the base step. The input ports follow the order up, u, lo of the de facto standard block.

 The first output is the first input: y(0) \= u(0) (no ramp from 0 at the start).

 The block works in discrete time on the base step: a variable-step run uses the step taken.

 #strong[Parameters];

 This block has no parameter.

 #strong[Algorithms];

 

- y(k) \= u(k) clamped to \[y(k-1) + lo\*dt, y(k-1) + up\*dt\]; the upper bound wins when the two bounds cross.
- The previous output is committed once per major step (UPDATE). #strong[Equation or Rule];

 #latex("y(k) = \\min\\left(\\max\\left(u(k),\\ y(k-1) + lo\\,\\Delta t\\right),\\ y(k-1) + up\\,\\Delta t\\right), \\quad y(0) = u(0)"); #strong[Extended Capabilities];

 Code generation: supported for C and Rust.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/nonlinear/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/nonlinear/RateLimiterDynamic.cpp", title: "Runtime")


== See also

#nlink(<nflow_blocks:nonlinear.RateLimiter>)[RateLimiter];, #nlink(<nflow_blocks:nonlinear.SaturationDynamic>)[SaturationDynamic];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
